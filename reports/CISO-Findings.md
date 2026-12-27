# Executive findings — Velvet Soul Records

Prepared by Keneisha Newman | Identity governance lab

The assessment identified five Entra agent identities across four blueprints, with all five enabled after successful reactivation of the Royalty Agent. All five had technical owners and business sponsors. PowerShell and Microsoft Graph discovery matched the observed portal count; a controlled simulation detected a missing owner and a live lifecycle test confirmed suspension and reactivation status. Finance data access remains unverified because the effective permissions of all agents and runtime authentication have not been assessed. Before production authorization, review direct and inherited permissions, scope access to business need, establish periodic sponsorship and activity reviews, and require approved lifecycle changes.

**Scope:** Lab identities only; no real finance data or working AI applications were used. The ownership violation was simulated and no actual ownership was removed.
