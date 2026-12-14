From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] playwright: 1.64.1 -> 1.65.2, python3Packages.playwright: 1.64.0 -> 1.65.3, playwright-mcp: 0.0.83 -> 0.0.84
Date: Mon, 14 Dec 2026 13:30:09 +0000
Message-ID: <594554.c7700537999@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554#issuecomment-7700537999
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214133009.i7fpmSKgVbfUhX_OLEn0oPIsZBVd6cpLkDYQ-nuCDzQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594554`
Commit: [`1e799382273a63815cebd5443d6f492797c371c7`](https://github.com/NixOS/nixpkgs/commit/1e799382273a63815cebd5443d6f492797c371c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e799382273a63815cebd5443d6f492797c371c7..pull/594554/head))
Merge: [`ac30b15ec049d380b1072105bbf65b5fa7bbec23`](https://github.com/NixOS/nixpkgs/commit/ac30b15ec049d380b1072105bbf65b5fa7bbec23)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/49253654307/attempts/1

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- python313Packages.batchspawner
- python313Packages.dockerspawner
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.oauthenticator
- python314Packages.batchspawner
- python314Packages.dockerspawner
- python314Packages.jupyterhub
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.oauthenticator
- python314Packages.jupyterhub-ldapauthenticator
- python313Packages.torchrl

  :white_check_mark: 100 packages built:

- adscan
- aider-chat-with-playwright
- changedetection-io
- aider-chat-full
- froide
- froide-govplan
- lacus
- authentik
- inventree
- lasuite-docs
- linkwarden
- lasuite-drive
- lasuite-meet
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-config-backup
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
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-sqids
- openhack
- netboxPlugins.netbox-facts
- omniroute
- pinnwand
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- peering-manager
- pretalx
- python313Packages.django-filer
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- paperless-ngx
- python313Packages.django-filingcabinet
- python313Packages.great-tables
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.pycookiecheat
- python313Packages.pytest-playwright
- python313Packages.playwrightcapture
- python313Packages.shiny
- python313Packages.lacuscore
- python313Packages.strawberry-graphql-django
- python313Packages.tf-playwright-stealth
- python313Packages.streamlit-folium
- python313Packages.reflex
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-rest-polymorphic
- python314Packages.django-polymorphic
- python314Packages.drf-standardized-errors
- python314Packages.drf-spectacular
- python314Packages.great-tables
- python314Packages.lacuscore
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.reflex
- python314Packages.shiny
- python314Packages.strawberry-graphql-django
- python314Packages.tf-playwright-stealth
- pytr
- radicle-desktop
- shot-scraper
- subcat
- python314Packages.streamlit-folium
- theharvester
- tandoor-recipes
- urlwatch
- umap
- xnldorker
- xnlinkfinder
- weblate

---
### `aarch64-linux`

  :white_check_mark: 113 packages built:

- adscan
- aider-chat-with-playwright
- changedetection-io
- authentik
- aider-chat-full
- froide
- inventree
- froide-govplan
- lacus
- lasuite-meet
- lasuite-drive
- lasuite-docs
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-facts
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
- omniroute
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- openhack
- pinnwand
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- peering-manager
- pretalx
- python313Packages.django-filer
- paperless-ngx
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.batchspawner
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.dockerspawner
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.django-filingcabinet
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.oauthenticator
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwrightcapture
- python313Packages.great-tables
- python313Packages.pytest-playwright
- python313Packages.lacuscore
- python313Packages.pycookiecheat
- python313Packages.shiny
- python313Packages.strawberry-graphql-django
- python313Packages.tf-playwright-stealth
- python314Packages.batchspawner
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.dockerspawner
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python313Packages.streamlit-folium
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.lacuscore
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.oauthenticator
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.great-tables
- python314Packages.shiny
- python313Packages.reflex
- python314Packages.strawberry-graphql-django
- python314Packages.tf-playwright-stealth
- pytr
- python314Packages.streamlit-folium
- shot-scraper
- subcat
- radicle-desktop
- python314Packages.reflex
- theharvester
- urlwatch
- umap
- xnldorker
- xnlinkfinder
- tandoor-recipes
- weblate

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 71 packages failed to build:

- aider-chat-full
- aider-chat-with-playwright
- changedetection-io
- froide-govplan
- lacus
- omniroute
- openhack
- paperless-ngx
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python313Packages.batchspawner
- python313Packages.django-filer
- python313Packages.django-filingcabinet
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.dockerspawner
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.great-tables
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.lacuscore
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.oauthenticator
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwrightcapture
- python313Packages.pycookiecheat
- python313Packages.pytest-playwright
- python313Packages.reflex
- python313Packages.shiny
- python313Packages.strawberry-graphql-django
- python313Packages.streamlit-folium
- python313Packages.tf-playwright-stealth
- python314Packages.batchspawner
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.dockerspawner
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.great-tables
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.lacuscore
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.oauthenticator
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.reflex
- python314Packages.shiny
- python314Packages.strawberry-graphql-django
- python314Packages.streamlit-folium
- python314Packages.tf-playwright-stealth
- pytr
- shot-scraper
- subcat
- tandoor-recipes
- theharvester
- urlwatch
- xnldorker
- xnlinkfinder

  :white_check_mark: 1 package built:

- radicle-desktop
