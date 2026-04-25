# HelloWorld React App

> BridgeLabz Frontend DOC01 — React Introduction

A progressive React application built through 9 use cases (UCs), demonstrating core React concepts from project setup to routing.

## Use Cases Covered

| Branch | UC | Feature |
|---|---|---|
| `feature/UC1-helloworld-setup` | UC1 | HelloWorld class component |
| `feature/UC2-interpolation` | UC2 | One-way data binding via state interpolation |
| `feature/UC3-property-binding` | UC3 | Property binding — `img src={logo}` |
| `feature/UC4-event-binding` | UC4 | Event binding — `onClick` opens URL |
| `feature/UC5-two-way-binding` | UC5 | `onChange` input → live `userName` in heading |
| `feature/UC6-validation` | UC6 | Regex validation — Initial Cap + min 3 chars |
| `feature/UC7-global-css` | UC7 | Global CSS + complete BridgeLabz page |
| `feature/UC8-routing` | UC8 | `react-router-dom` v5 — `<Router>/<Switch>/<Route>` |
| `feature/UC9-home-component` | UC9 | Dedicated `<Home />` component at `/home` |

## Tech Stack

- React 18 (class components)
- react-router-dom v5
- CSS custom properties (design tokens)

## Setup

```bash
npm install
npm start
```

Runs on [http://localhost:3000](http://localhost:3000)

## Branch Strategy

```
main        ← README only
└── develop ← full project (merged via --no-ff)
    ├── feature/UC1-helloworld-setup
    ├── feature/UC2-interpolation
    ├── feature/UC3-property-binding
    ├── feature/UC4-event-binding
    ├── feature/UC5-two-way-binding
    ├── feature/UC6-validation
    ├── feature/UC7-global-css
    ├── feature/UC8-routing
    └── feature/UC9-home-component
```

All feature branches are **kept alive** on GitHub.

## Commit Convention

```
[Aaditya]: <message>
```
