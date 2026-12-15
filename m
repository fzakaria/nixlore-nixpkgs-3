From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Tue, 15 Dec 2026 09:08:37 +0000
Message-ID: <602680.c7729559661@nixpkgs.nixlore.dev>
In-Reply-To: <602680@nixpkgs.nixlore.dev>
References: <602680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602680#issuecomment-7729559661
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602680 --tests`
Commit: `f88f1fe9894f5d0220f9fb9e8f37d1a3e5872f5f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- netbox.tests.satisfiesBaseRequirements (netbox_4_7.tests.satisfiesBaseRequirements)

  ✅ 2 tests built:

- glances.tests.service
- netbox.tests.netbox (netbox_4_7.tests.netbox)

  ✅ 38 packages built:

- glances
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-lists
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
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-config-backup
- python313Packages.pyinstrument
- netboxPlugins.netbox-documents
- python314Packages.coffea
- python314Packages.pyinstrument
- python314Packages.strawberry-graphql
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.strawberry-graphql-django
- python313Packages.coffea

---

netbox.tests.satisfiesBaseRequirements
<pre>  - django-prometheus!=2.4.1,&lt;2.5.0,&gt;=2.4.0 not satisfied by version 2.5.0
  - django-rich not installed
  - djangorestframework==3.18.0 not satisfied by version 3.18.3
  - pymdown-extensions not installed</pre>
