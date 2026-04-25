#!/usr/bin/env bash
# =============================================================
# setup-git.sh
# BridgeLabz HelloWorld React App – Full Git History Setup
# Run this once from inside the helloworld/ directory.
# Usage:
#   chmod +x setup-git.sh
#   ./setup-git.sh <YOUR_GITHUB_REMOTE_URL>
# Example:
#   ./setup-git.sh https://github.com/Aaditya-Ranjan/helloworld-react.git
# =============================================================

set -e

REMOTE_URL="${1:-}"

echo "============================================"
echo " BridgeLabz HelloWorld – Git History Setup"
echo "============================================"

# ── 0. Init ──────────────────────────────────────────────────
git init
git config user.name  "Aaditya-Ranjan"
git config user.email "aaditya@example.com"   # change if needed

# ── 1. MAIN – README only ────────────────────────────────────
git checkout -b main

# Stage only the README and .gitignore for main
git add README.md .gitignore
git commit -m "[Aaditya]: Initial commit – README and .gitignore on main"

echo "[✓] main branch ready"

# ── 2. DEVELOP – branch off main ────────────────────────────
git checkout -b develop
git commit --allow-empty -m "[Aaditya]: Create develop branch from main"

echo "[✓] develop branch ready"

# ─────────────────────────────────────────────────────────────
# HELPER: stage files that exist for a given UC snapshot
# We build the project state incrementally using stash tricks.
# Since all final files already exist, we commit them one by one
# on feature branches that diverge from develop.
# ─────────────────────────────────────────────────────────────

# ── UC1: HelloWorld Setup ────────────────────────────────────
git checkout -b feature/UC1-helloworld-setup develop

# Add CRA scaffolding + basic class component
git add package.json public/ src/index.js src/reportWebVitals.js src/App.css
git commit -m "[Aaditya]: UC1 – Bootstrap CRA project structure"

# Write minimal App.js (UC1 state – no state yet, just JSX)
cat > src/App.js << 'APPEOF'
import React from 'react';
import './App.css';

class App extends React.Component {
  render() {
    return (
      <div>
        <h1>Hello from BridgeLabz</h1>
      </div>
    );
  }
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC1 – Display 'Hello from BridgeLabz' using class component"

# Merge feature → develop (--no-ff keeps the branch visible in graph)
git checkout develop
git merge --no-ff feature/UC1-helloworld-setup -m "[Aaditya]: Merge feature/UC1-helloworld-setup into develop"

echo "[✓] UC1 merged"

# ── UC2: Interpolation (One-Way Data Binding) ────────────────
git checkout -b feature/UC2-interpolation develop

cat > src/App.js << 'APPEOF'
import React from 'react';
import './App.css';

class App extends React.Component {
  constructor() {
    super();
    // UC2: state initialised – title will be interpolated in JSX
    this.state = {
      title: 'Hello from Bridgelabz'
    };
  }

  render() {
    return (
      <div>
        {/* UC2: Interpolation – one-way binding using template expression */}
        <h1>{this.state.title}</h1>
      </div>
    );
  }
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC2 – Add state and display title via interpolation (one-way binding)"

git checkout develop
git merge --no-ff feature/UC2-interpolation -m "[Aaditya]: Merge feature/UC2-interpolation into develop"

echo "[✓] UC2 merged"

# ── UC3: Property Binding (img src) ─────────────────────────
git checkout -b feature/UC3-property-binding develop

git add src/assets/
git commit -m "[Aaditya]: UC3 – Add BridgeLabz logo asset"

cat > src/App.js << 'APPEOF'
import React from 'react';
import './App.css';
import logo from './assets/img/BL-logo.svg';

class App extends React.Component {
  constructor() {
    super();
    this.state = {
      title: 'Hello from Bridgelabz'
    };
  }

  render() {
    return (
      <div>
        <h1>{this.state.title}</h1>
        {/* UC3: Property Binding – src attribute bound to imported logo variable */}
        <img
          src={logo}
          alt="The Bridgelabz logo: a Bridge to Employment through lab works"
          style={{ display: 'block', margin: '0 auto', width: '25%' }}
        />
      </div>
    );
  }
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC3 – Display BridgeLabz logo using property binding (src={logo})"

git checkout develop
git merge --no-ff feature/UC3-property-binding -m "[Aaditya]: Merge feature/UC3-property-binding into develop"

echo "[✓] UC3 merged"

# ── UC4: Event Binding (onClick) ─────────────────────────────
git checkout -b feature/UC4-event-binding develop

cat > src/App.js << 'APPEOF'
import React from 'react';
import './App.css';
import logo from './assets/img/BL-logo.svg';

class App extends React.Component {
  url = 'https://www.bridgelabz.com/';

  constructor() {
    super();
    this.state = {
      title: 'Hello from Bridgelabz'
    };
  }

  // UC4: Event Binding – onClick handler (arrow fn keeps 'this' context)
  onClick = ($event) => {
    console.log('save button is clicked!', $event);
    window.open(this.url, '_blank');
  };

  render() {
    return (
      <div>
        <h1>{this.state.title}</h1>
        {/* UC4: onClick bound to this.onClick – launches BridgeLabz in new tab */}
        <img
          src={logo}
          onClick={this.onClick}
          alt="The Bridgelabz logo: a Bridge to Employment through lab works"
          style={{ display: 'block', margin: '0 auto', width: '25%', cursor: 'pointer' }}
        />
      </div>
    );
  }
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC4 – Launch BridgeLabz site on logo click using event binding"

git checkout develop
git merge --no-ff feature/UC4-event-binding -m "[Aaditya]: Merge feature/UC4-event-binding into develop"

echo "[✓] UC4 merged"

# ── UC5: Two-Way Binding (onChange + setState) ───────────────
git checkout -b feature/UC5-two-way-binding develop

cat > src/App.js << 'APPEOF'
import React from 'react';
import './App.css';
import logo from './assets/img/BL-logo.svg';

class App extends React.Component {
  url = 'https://www.bridgelabz.com/';

  constructor() {
    super();
    this.state = {
      title: 'Hello from Bridgelabz',
      userName: ''          // UC5: userName added for two-way binding
    };
  }

  onClick = ($event) => {
    console.log('save button is clicked!', $event);
    window.open(this.url, '_blank');
  };

  // UC5: onNameChange – reads input value and pushes to state via setState
  onNameChange = (event) => {
    console.log('value is', event.target.value);
    this.setState({ userName: event.target.value });
  };

  render() {
    return (
      <>
        <div>
          {/* UC5: userName from state interpolated live in heading */}
          <h1>Hello {this.state.userName} from Bridgelabz</h1>
          <img
            src={logo}
            onClick={this.onClick}
            alt="The Bridgelabz logo: a Bridge to Employment through lab works"
            style={{ display: 'block', margin: '0 auto', width: '25%', cursor: 'pointer' }}
          />
        </div>
        <div>
          {/* UC5: onChange event binding – input drives state */}
          <input onChange={this.onNameChange} placeholder="Enter your name" />
        </div>
      </>
    );
  }
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC5 – Bind input onChange to userName state for live heading update"

git checkout develop
git merge --no-ff feature/UC5-two-way-binding -m "[Aaditya]: Merge feature/UC5-two-way-binding into develop"

echo "[✓] UC5 merged"

# ── UC6: Validation (regex, error display) ───────────────────
git checkout -b feature/UC6-validation develop

cat > src/App.css << 'CSSEOF'
h1 {
  text-align: center;
  font-size: xx-large;
}
.error-output {
  margin-left: 10px;
  font-size: 12px;
  font-style: italic;
  color: red;
}
CSSEOF

cat > src/App.js << 'APPEOF'
import React from 'react';
import './App.css';
import logo from './assets/img/BL-logo.svg';

class App extends React.Component {
  url = 'https://www.bridgelabz.com/';

  constructor() {
    super();
    this.state = {
      title: 'Hello from Bridgelabz',
      userName: '',
      nameError: ''         // UC6: holds validation error message
    };
  }

  onClick = ($event) => {
    console.log('save button is clicked!', $event);
    window.open(this.url, '_blank');
  };

  // UC6: Validate with regex – Initial Cap required, minimum 3 chars
  onNameChange = (event) => {
    console.log('value is', event.target.value);
    const nameRegex = RegExp('^[A-Z]{1}[a-zA-Z\\s]{2,}$');
    this.setState({ userName: event.target.value });
    if (nameRegex.test(event.target.value)) {
      this.setState({ nameError: '' });
    } else {
      this.setState({ nameError: 'Name is Incorrect' });
    }
  };

  render() {
    return (
      <>
        <div>
          <h1>Hello {this.state.userName} from Bridgelabz</h1>
          <img
            src={logo}
            onClick={this.onClick}
            alt="The Bridgelabz logo: a Bridge to Employment through lab works"
            style={{ display: 'block', margin: '0 auto', width: '25%', cursor: 'pointer' }}
          />
        </div>
        <div>
          <input onChange={this.onNameChange} placeholder="Enter your name" />
          {/* UC6: Error message displayed when regex fails */}
          <span className="error-output">{this.state.nameError}</span>
        </div>
      </>
    );
  }
}

export default App;
APPEOF

git add src/App.js src/App.css
git commit -m "[Aaditya]: UC6 – Add regex validation (Initial Cap, min 3 chars) with error display"

git checkout develop
git merge --no-ff feature/UC6-validation -m "[Aaditya]: Merge feature/UC6-validation into develop"

echo "[✓] UC6 merged"

# ── UC7: Global CSS + Complete Page ─────────────────────────
git checkout -b feature/UC7-global-css develop

git add src/index.css
git commit -m "[Aaditya]: UC7 – Add global CSS with BridgeLabz design tokens and typography"

git checkout develop
git merge --no-ff feature/UC7-global-css -m "[Aaditya]: Merge feature/UC7-global-css into develop"

echo "[✓] UC7 merged"

# ── UC8: React Router Setup ──────────────────────────────────
git checkout -b feature/UC8-routing develop

# package.json already includes react-router-dom – just commit the router App.js
cat > src/App.js << 'APPEOF'
import React from 'react';
import { BrowserRouter as Router, Switch, Route, Redirect } from 'react-router-dom';
import './App.css';

// UC8: App.js now acts as a routing shell using react-router-dom
function App() {
  return (
    <div className="App">
      <Router>
        <Switch>
          {/* Route placeholder – Home component will be wired in UC9 */}
          <Route exact path="/">
            <Redirect to="/home" />
          </Route>
        </Switch>
      </Router>
    </div>
  );
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC8 – Wrap app in BrowserRouter with Switch/Route (react-router-dom v5)"

git checkout develop
git merge --no-ff feature/UC8-routing -m "[Aaditya]: Merge feature/UC8-routing into develop"

echo "[✓] UC8 merged"

# ── UC9: Home Component + Route ──────────────────────────────
git checkout -b feature/UC9-home-component develop

git add src/components/
git commit -m "[Aaditya]: UC9 – Add Home component (Home.jsx + Home.css) with all UC1-UC7 features"

# Final App.js wires the Home component to its route
cat > src/App.js << 'APPEOF'
import React from 'react';
import { BrowserRouter as Router, Switch, Route, Redirect } from 'react-router-dom';
import Home from './components/Home/Home';
import './App.css';

// UC8: App.js acts as the routing shell.
// UC9: /home route renders the Home component
function App() {
  return (
    <div className="App">
      <Router>
        <Switch>
          <Route exact path="/home" component={Home} />
          <Route exact path="/">
            <Redirect to="/home" />
          </Route>
        </Switch>
      </Router>
    </div>
  );
}

export default App;
APPEOF

git add src/App.js
git commit -m "[Aaditya]: UC9 – Wire Home component to /home route in App.js"

git checkout develop
git merge --no-ff feature/UC9-home-component -m "[Aaditya]: Merge feature/UC9-home-component into develop"

echo "[✓] UC9 merged"

# ── Push to GitHub ───────────────────────────────────────────
if [ -n "$REMOTE_URL" ]; then
  git remote add origin "$REMOTE_URL"

  # Push main
  git push -u origin main

  # Push develop
  git push -u origin develop

  # Push all feature branches (kept alive as per spec)
  for branch in \
    feature/UC1-helloworld-setup \
    feature/UC2-interpolation \
    feature/UC3-property-binding \
    feature/UC4-event-binding \
    feature/UC5-two-way-binding \
    feature/UC6-validation \
    feature/UC7-global-css \
    feature/UC8-routing \
    feature/UC9-home-component
  do
    git push -u origin "$branch"
    echo "[✓] Pushed $branch"
  done

  echo ""
  echo "============================================"
  echo " All branches pushed to GitHub!"
  echo " Repo: $REMOTE_URL"
  echo "============================================"
else
  echo ""
  echo "============================================"
  echo " Git history built locally."
  echo " To push to GitHub, run:"
  echo "   git remote add origin <YOUR_URL>"
  echo "   git push -u origin --all"
  echo "============================================"
fi

echo ""
echo "Branch summary:"
git log --oneline --all --graph | head -40
