# Operations and release contract

## Change lifecycle
1. Review the change and expected resources, identity and blast radius.
2. Run the repository's validation pipeline; failure blocks release.
3. Deploy to an isolated staging environment with representative inputs.
4. Capture observed health, logs, recovery behavior and rollback evidence.
5. Promote through an authorized change process only after approval.

## Acceptance gates
- No committed credentials, customer information or unreviewed infrastructure access.
- CI checks must pass for the exact release commit.
- Establish environment-specific security boundaries, monitored availability targets and ownership.
- Exercise rollback or recovery on isolated resources before promotion.
- Record unresolved risks and verify the operational handover.

## Incident workflow
Declare severity and scope, preserve evidence, assign an owner, select the least-disruptive reversible mitigation, verify service recovery, and record follow-up actions. Do not claim an incident resolved solely because a deployment or backup command completed.

## Evidence status
This repository is an independent engineering implementation. Configured checks are not proof of live deployment. Link actual workflow runs and deployment validation reports in the release record. No undocumented employer experience, SLO, scale or performance metric is asserted.
