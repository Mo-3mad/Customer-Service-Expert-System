<div align="center">

# Customer Service Expert System

**Rule-based SWI-Prolog expert system for e-payments and digital finance support, mapping 15 structured customer queries across 6 domains to actionable resolution rules through an interactive menu-driven CLI.**

[![Prolog](https://img.shields.io/badge/SWI--Prolog-Knowledge%20Base-FF6B35?style=for-the-badge&logo=prolog&logoColor=white)](Customer%20Service%20Expert%20System/NEW.pl)
[![AI](https://img.shields.io/badge/AI-Rule--Based%20Expert%20System-10b981?style=for-the-badge)](Predicates)
[![Architecture](https://img.shields.io/badge/Diagrams-7%20Predicate%20Flows-38bdf8?style=for-the-badge)](Predicates)

[Watch CLI Demo Video](Customer%20Service%20Support%20Demo.mp4) · [Prolog Knowledge Base (`NEW.pl`)](Customer%20Service%20Expert%20System/NEW.pl) · [Predicate Diagrams](Predicates)

</div>

---

## Predicate Flow Preview

<table>
  <tr>
    <td align="center" width="50%">
      <img src="Predicates/Facts_Issues_Categories.png" alt="Facts, Issues, and Categories Diagram" /><br/>
      <sub><b>Knowledge Base Facts &amp; Categories</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="Predicates/Resolving%20Rules.png" alt="Issue Resolution Rules Diagram" /><br/>
      <sub><b>Category Resolution Rules</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="Predicates/Handling%20Query.png" alt="Query Handling Predicate Flow" /><br/>
      <sub><b>Query Matching &amp; Fallback Flow</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="Predicates/Another%20Isuue.png" alt="Session Continuation Predicate" /><br/>
      <sub><b>Interactive Loop &amp; Session Exit</b></sub>
    </td>
  </tr>
</table>

---

## Overview

Built for an **e-payments and digital finance solutions** support domain, this expert system uses declarative `issue(Category, Issue)` facts and interactive predicates (`start/0`, `main_menu/0`, `handle_query/1`, `resolve_issue/1`) to guide customers to targeted troubleshooting steps, self-service instructions, or hotline escalation (`19754`).

### Supported Knowledge Base Domains (6 Categories · 15 Issues)

| Category Atom | Supported User Queries |
|---|---|
| `account_management` | `'I forgot my password'`, `'I need to update my contact information'`, `'I want to change my email address'`, `'I want to delete my account'` |
| `billing` | `'How much does it charge per transaction?'`, `'Vouchers and Promo codes'`, `'I want to request a refund'` |
| `security` | `'I need help with two-factor authentication'`, `'I think someone signed into my account'` |
| `subscription` | `'I want to cancel my subscription'`, `'I want to upgrade/downgrade my subscription'` |
| `support` | `'I want to contact customer support'`, `'I want to provide feedback or suggestions'` |
| `troubleshooting` | `'My device keeps restarting'`, `'There is a system crash in my area'` |

---

## Inference & Interaction Flow

```mermaid
flowchart TD
  Start["start/0 · Wait Key & welcome_message/0"] --> Menu["main_menu/0<br/>List issues by category? (y/n)"]
  Menu -->|y| Show["display_all_issues/0 via forall/2"] --> Prompt
  Menu -->|n| Prompt["prompt_for_issue/0<br/>read_line_to_codes -> atom_codes"]
  Prompt --> Query{"handle_query(Issue)<br/>Match issue(Category, Issue)?"}
  Query -->|Yes| Resolve["resolve_issue(Category)<br/>Guidance / Hotline 19754 / Branch"]
  Query -->|No| Fallback["Print fallback -> display_all_issues/0"] --> Prompt
  Resolve --> Another{"Another issue? (y/n)"}
  Another -->|y| Prompt
  Another -->|n| End["Thank you for contacting customer service."]
```

---

## Repository Structure

```text
Customer-Service-Expert-System/
├── Customer Service Expert System/
│   └── NEW.pl                                     # SWI-Prolog knowledge base & interactive CLI
├── Customer Service Support Demo.mp4              # Interactive session walkthrough video
├── Predicates/                                    # Visual predicate & decision-tree diagrams
│   ├── Facts_Issues_Categories.png
│   ├── Start,Main menu and Welcome message.png
│   ├── Handling user's choices.png
│   ├── Handling Query.png
│   ├── Handling Issue.png
│   ├── Resolving Rules.png
│   └── Another Isuue.png
└── README.md
```

---

## Getting Started

> **Requirement:** Uses SWI-Prolog built-in predicates (`get_single_char/1`, `read_line_to_codes/2`, `forall/2`).

```bash
# Launch SWI-Prolog with the knowledge base
swipl "Customer Service Expert System/NEW.pl"
```

At the Prolog prompt, start the interactive support session:

```prolog
?- start.
```

*(Note: Issue queries are matched exactly against the `issue/2` facts; choose `y` at the main menu to list every supported query verbatim.)*

---

## Author

**Mohamed Emad Fawzy**  
GitHub: [@Mo-3mad](https://github.com/Mo-3mad) · LinkedIn: [moo-emad](https://linkedin.com/in/moo-emad)
