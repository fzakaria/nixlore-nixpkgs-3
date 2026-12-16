From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 4.7.6 -> 4.7.8
Date: Wed, 16 Dec 2026 20:20:17 +0000
Message-ID: <601087.c7784492670@nixpkgs.nixlore.dev>
In-Reply-To: <601087@nixpkgs.nixlore.dev>
References: <601087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601087#issuecomment-7784492670
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216202017.W4VYo9zfNvy1_dSaQAh1TBdlN5fmeM70iLNjIds0OoI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f69e9dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/f69e9dd3a835f490ecfe1c2a41b936d5c637113c))

Command: `nixpkgs-review pr 601087 --tests`
Commit: [`e6a1283f0770636c0f89f9a35cfd5e2e8c8a0fd2`](https://github.com/NixOS/nixpkgs/commit/e6a1283f0770636c0f89f9a35cfd5e2e8c8a0fd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6a1283f0770636c0f89f9a35cfd5e2e8c8a0fd2..pull/601087/head))
Merge: [`746a9149594bd1b1782f2cf53c6134c2161f7230`](https://github.com/NixOS/nixpkgs/commit/746a9149594bd1b1782f2cf53c6134c2161f7230)

Triggered by @phanirithvij (29627898)
Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/49893378102/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- netbox.tests.satisfiesBaseRequirements (netbox_4_7.tests.satisfiesBaseRequirements)
:white_check_mark: 1 test built:

- netbox.tests.netbox (netbox_4_7.tests.netbox)
:white_check_mark: 30 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-diode
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-documents

---
### `aarch64-linux`
:x: 1 package failed to build:

- netbox.tests.satisfiesBaseRequirements (netbox_4_7.tests.satisfiesBaseRequirements)
:white_check_mark: 1 test built:

- netbox.tests.netbox (netbox_4_7.tests.netbox)
:white_check_mark: 30 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-diode
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-rir-manager
