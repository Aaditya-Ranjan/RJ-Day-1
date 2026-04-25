import React from 'react';
import logo from '../../assets/img/BL-logo.svg';
import './Home.css';

/**
 * Home Component
 *
 * UC1  – Renders "Hello from BridgeLabz" (class component)
 * UC2  – Interpolation: title displayed via {this.state.title}
 * UC3  – Property Binding: logo linked to <img src={logo} />
 * UC4  – Event Binding: onClick opens BridgeLabz URL in a new tab
 * UC5  – Two-Way Binding: onChange input updates userName in state
 * UC6  – Validation: regex ensures Initial Cap + min 3 letters
 * UC7  – Consumes global CSS; adds component-level layout styles
 */
class Home extends React.Component {

  // UC4: class-level property (not in state – doesn't cause re-render)
  url = 'https://www.bridgelabz.com/';

  constructor() {
    super();
    // UC2: state initialised with title (interpolation demo)
    // UC5: userName added for two-way binding
    // UC6: nameError added for validation feedback
    this.state = {
      title: 'Hello from BridgeLabz',
      userName: '',
      nameError: ''
    };
  }

  // UC4: Event Binding – handles logo click
  onClick = ($event) => {
    console.log('Logo clicked!', $event);
    window.open(this.url, '_blank');
  };

  // UC5 + UC6: onChange handler – updates state AND validates
  onNameChange = (event) => {
    // UC6: regex – must start with a capital letter, min 3 total chars
    const nameRegex = RegExp('^[A-Z]{1}[a-zA-Z\\s]{2,}$');
    // UC5: update userName so heading re-renders immediately
    this.setState({ userName: event.target.value });
    if (nameRegex.test(event.target.value)) {
      this.setState({ nameError: '' });
    } else {
      this.setState({ nameError: 'Name is Incorrect – must start with a capital letter and have at least 3 characters.' });
    }
  };

  render() {
    return (
      <div className="home-wrapper">

        {/* ── Header bar ─────────────────────────────── */}
        <header className="home-header">
          <span className="header-brand">BridgeLabz</span>
          <span className="header-tagline">Employability Delivered</span>
        </header>

        {/* ── Main card ──────────────────────────────── */}
        <main className="home-main">
          <div className="home-card">

            {/* UC1 + UC2: Interpolation – title from state, userName from input */}
            <h1 className="home-title">
              Hello{this.state.userName ? ` ${this.state.userName}` : ''} from BridgeLabz
            </h1>

            {/* UC3: Property Binding – src bound to imported logo variable */}
            {/* UC4: Event Binding  – onClick fires this.onClick */}
            <img
              src={logo}
              alt="The BridgeLabz logo: a Bridge to Employment through lab works"
              className="home-logo"
              onClick={this.onClick}
              title="Click to visit BridgeLabz.com"
            />

            {/* UC5: Two-Way Binding via onChange */}
            <div className="input-group">
              <label htmlFor="username-input" className="input-label">
                Your Name
              </label>
              <input
                id="username-input"
                type="text"
                className="home-input"
                placeholder="Enter your name…"
                onChange={this.onNameChange}
              />
              {/* UC6: Validation error message */}
              {this.state.nameError && (
                <span className="error-output">{this.state.nameError}</span>
              )}
            </div>

            {/* UC7: Full page content – populated from component state / props */}
            <section className="about-section">
              <p className="about-intro">At BridgeLabz, we&apos;re a community of</p>
              <ul className="about-list">
                <li>technologists</li>
                <li>thinkers</li>
                <li>builders</li>
              </ul>
              <p>
                Working together to keep the Tech Employability of Engineers alive and
                accessible, so Tech Companies worldwide can get contributors and creators
                for Technology Solutions. We believe this act of human collaboration
                across an employability platform is essential to individual growth and
                our collective future.
              </p>
              <p>
                To know about us, visit{' '}
                <a href="https://www.bridgelabz.com" target="_blank" rel="noopener noreferrer">
                  BridgeLabz
                </a>{' '}
                to learn even more about our mission i.e.{' '}
                <strong>Employability to all</strong>.
              </p>
            </section>

          </div>
        </main>

      </div>
    );
  }
}

export default Home;
