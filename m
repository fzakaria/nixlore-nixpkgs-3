From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.11] playwright: 1.64.1 -> 1.65.2, python3Packages.playwright: 1.64.0 -> 1.65.3, playwright-mcp: 0.0.83 -> 0.0.84
Date: Sat, 19 Dec 2026 23:49:49 +0000
Message-ID: <604656.c7876956261@nixpkgs.nixlore.dev>
In-Reply-To: <604656@nixpkgs.nixlore.dev>
References: <604656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604656#issuecomment-7876956261
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604656`
Commit: `6bf87487cc0b452d2c58d606e3760bafab9df272`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- radicle-desktop

  ❌ 3 packages failed to build:

- froide
- umap
- weblate

  ✅ 111 packages built:

- linkwarden
- lacus
- changedetection-io
- aider-chat-with-playwright
- aider-chat-full
- lasuite-drive
- lasuite-meet
- froide-govplan
- lasuite-docs
- netbox (netbox_4_7)
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-security
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-bgp
- omniroute
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-qrcode
- pinnwand
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-rir-manager
- openhack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-contract
- authentik
- inventree
- netboxPlugins.netbox-facts
- python313Packages.playwright
- python313Packages.mkdocs-swagger-ui-tag
- peering-manager
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- python313Packages.pytest-playwright
- python313Packages.playwright-stealth
- python313Packages.pycookiecheat
- pretalx
- python313Packages.tf-playwright-stealth
- python314Packages.batchspawner
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.dockerspawner
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python313Packages.playwrightcapture
- python314Packages.jupyterhub
- python314Packages.django-filer
- paperless-ngx
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python314Packages.jupyterhub-systemdspawner
- python314Packages.lacuscore
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.pytest-playwright
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.pycookiecheat
- python313Packages.django-filer
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.oauthenticator
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- shot-scraper
- python314Packages.tf-playwright-stealth
- python314Packages.shiny
- subcat
- python314Packages.django-filingcabinet
- python314Packages.streamlit-folium
- python314Packages.great-tables
- xnldorker
- xnlinkfinder
- python313Packages.jupyterhub
- python313Packages.oauthenticator
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-systemdspawner
- python313Packages.dockerspawner
- python314Packages.strawberry-graphql-django
- urlwatch
- python313Packages.batchspawner
- pytr
- python314Packages.reflex
- adscan
- theharvester
- tandoor-recipes
- python313Packages.strawberry-graphql-django
- python313Packages.lacuscore
- python313Packages.django-filingcabinet
- python313Packages.shiny
- python313Packages.great-tables
- python313Packages.streamlit-folium
- python313Packages.reflex
- python313Packages.torchrl

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- radicle-desktop

  ✅ 112 packages built:

- lacus
- changedetection-io
- adscan
- lasuite-drive
- lasuite-meet
- authentik
- netbox (netbox_4_7)
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-notices
- inventree
- netboxPlugins.netbox-inventory
- lasuite-docs
- netboxPlugins.netbox-routing
- playwright (playwright-driver)
- netboxPlugins.netbox-peering-manager
- playwright-test
- playwright-mcp
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-cable-labels
- omniroute
- netboxPlugins.netbox-fms
- froide
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-napalm-plugin
- froide-govplan
- netboxPlugins.netbox-facts
- peering-manager
- python313Packages.playwright
- netboxPlugins.netbox-config-backup
- python313Packages.pytest-playwright
- python313Packages.playwright-stealth
- openhack
- pinnwand
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.tf-playwright-stealth
- python313Packages.pycookiecheat
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- pretalx
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.great-tables
- python313Packages.playwrightcapture
- python314Packages.jupyterhub
- python314Packages.batchspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.dockerspawner
- python314Packages.mkdocs-swagger-ui-tag
- python314Packages.oauthenticator
- python314Packages.playwright
- python314Packages.playwright-stealth
- python314Packages.playwrightcapture
- python314Packages.pycookiecheat
- python314Packages.pytest-playwright
- python314Packages.lacuscore
- python314Packages.shiny
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-systemdspawner
- python314Packages.strawberry-graphql-django
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- shot-scraper
- python314Packages.tf-playwright-stealth
- subcat
- python314Packages.reflex
- pytr
- theharvester
- python313Packages.lacuscore
- xnldorker
- xnlinkfinder
- python313Packages.django-filer
- python313Packages.strawberry-graphql-django
- python313Packages.jupyterhub
- python313Packages.jupyterhub-systemdspawner
- python313Packages.dockerspawner
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.batchspawner
- urlwatch
- tandoor-recipes
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.jupyterhub-tmpauthenticator
- umap
- python313Packages.oauthenticator
- python313Packages.shiny
- python314Packages.streamlit-folium
- python313Packages.great-tables
- python313Packages.streamlit-folium
- python313Packages.reflex
- python313Packages.django-filingcabinet
- weblate
- paperless-ngx
- aider-chat-with-playwright
- aider-chat-full

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- radicle-desktop

  ✅ 71 packages built:

- playwright (playwright-driver)
- omniroute
- playwright-test
- playwright-mcp
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.pytest-playwright
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.pycookiecheat
- python313Packages.django-polymorphic
- python313Packages.django-rest-polymorphic
- python313Packages.playwrightcapture
- python313Packages.tf-playwright-stealth
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.django-filer
- python314Packages.django-polymorphic
- python314Packages.django-rest-polymorphic
- python314Packages.django-filer
- python313Packages.strawberry-graphql-django
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.jupyterhub
- python314Packages.dockerspawner
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.batchspawner
- python314Packages.mkdocs-swagger-ui-tag
- python313Packages.jupyterhub
- python313Packages.batchspawner
- python314Packages.playwright
- python314Packages.playwright-stealth
- python313Packages.jupyterhub-ldapauthenticator
- python314Packages.pytest-playwright
- python314Packages.pycookiecheat
- python313Packages.oauthenticator
- python314Packages.playwrightcapture
- python313Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-ldapauthenticator
- openhack
- python314Packages.oauthenticator
- python313Packages.dockerspawner
- subcat
- python314Packages.tf-playwright-stealth
- python314Packages.jupyterhub-systemdspawner
- shot-scraper
- pytr
- python313Packages.jupyterhub-systemdspawner
- xnldorker
- urlwatch
- xnlinkfinder
- python314Packages.shiny
- python313Packages.shiny
- python314Packages.great-tables
- python313Packages.great-tables
- changedetection-io
- python314Packages.django-filingcabinet
- python313Packages.django-filingcabinet
- python314Packages.strawberry-graphql-django
- tandoor-recipes
- python314Packages.streamlit-folium
- python313Packages.streamlit-folium
- python314Packages.lacuscore
- lacus
- froide-govplan
- python313Packages.reflex
- python314Packages.reflex
- theharvester
- python313Packages.lacuscore
- paperless-ngx
- aider-chat-with-playwright
- aider-chat-full

---

Error logs: `x86_64-linux`

froide
<pre>ERROR froide/foirequest/tests/test_request.py::test_postal_reply - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_project.py::test_project_mass_mail - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_logged_out_actions_forbidden - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_project.py::RequestProjectTest::test_draft_project - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_full_text_request - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_csv_new_import - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_set_message_sender - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_too_long_subject - django.db.utils.OperationalError: out of shared memory
=========== 34 passed, 65 warnings, 297 errors in 515.06s (0:08:35) ============
stopping postgresql
waiting for server to shut down....2026-12-19 22:44:24.362 UTC [4688] LOG:  received fast shutdown request
2026-12-19 22:44:24.363 UTC [4688] LOG:  aborting any active transactions
2026-12-19 22:44:24.364 UTC [4688] LOG:  background worker &quot;logical replication launcher&quot; (PID 4697) exited with exit code 1
2026-12-19 22:44:24.494 UTC [4692] LOG:  checkpoint complete: wrote 3054 buffers (18.6%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 32 recycled; write=221.289 s, sync=0.105 s, total=221.920 s; sync files=19961, longest=0.001 s, average=0.001 s; distance=529893 kB, estimate=529893 kB; lsn=0/238EB468, redo lsn=0/21CF1848
2026-12-19 22:44:24.495 UTC [4692] LOG:  shutting down
2026-12-19 22:44:24.495 UTC [4692] LOG:  checkpoint starting: shutdown immediate
2026-12-19 22:44:24.593 UTC [4692] LOG:  checkpoint complete: wrote 1666 buffers (10.2%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.023 s, sync=0.074 s, total=0.099 s; sync files=348, longest=0.001 s, average=0.001 s; distance=28647 kB, estimate=479768 kB; lsn=0/238EB4E0, redo lsn=0/238EB4E0
2026-12-19 22:44:24.621 UTC [4688] LOG:  database system is shut down
 done
server stopped</pre>

umap
<pre>ERROR umap/tests/test_map_views.py::test_ogp_links - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_anyone_can_access_anonymous_map - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_authenticated_user_can_star_map - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_non_editor_cannot_access_map_if_share_status_private - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_create - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_sha1_anonymous_edit_url - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_map_attach_owner - django.db.utils.OperationalError: out of shared memory
================== 19 passed, 256 errors in 656.80s (0:10:56) ==================
Loaded local config from umap/tests/settings.py
stopping postgresql
waiting for server to shut down....2026-12-19 22:44:01.548 UTC [1282] LOG:  received fast shutdown request
2026-12-19 22:44:01.549 UTC [1282] LOG:  aborting any active transactions
2026-12-19 22:44:01.550 UTC [1282] LOG:  background worker &quot;logical replication launcher&quot; (PID 1291) exited with exit code 1
2026-12-19 22:44:01.624 UTC [1286] LOG:  checkpoint complete: wrote 1574 buffers (9.6%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=59.304 s, sync=0.047 s, total=59.407 s; sync files=384, longest=0.001 s, average=0.001 s; distance=35300 kB, estimate=359695 kB; lsn=0/1BC68338, redo lsn=0/1BC682A8
2026-12-19 22:44:01.624 UTC [1286] LOG:  shutting down
2026-12-19 22:44:01.625 UTC [1286] LOG:  checkpoint starting: shutdown immediate
2026-12-19 22:44:01.625 UTC [1286] LOG:  checkpoint complete: wrote 0 buffers (0.0%), wrote 0 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.002 s; sync files=0, longest=0.000 s, average=0.000 s; distance=0 kB, estimate=323726 kB; lsn=0/1BC683B0, redo lsn=0/1BC683B0
2026-12-19 22:44:01.650 UTC [1282] LOG:  database system is shut down
 done
server stopped</pre>

weblate
<pre>ERROR weblate/vcs/tests/test_vcs.py::VCSSubversionBranchTest::test_remove_stale_branches_ignores_command_errors - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSLocalTest::test_commit - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_workspace_removal_survives_github_failure - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSGerritTest::test_update_remote_runtime_private_url_rejected - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSBitbucketCloudTest::test_upstream_changes_rename - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSHgTest::test_merge_both - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSSubversionTest::test_validate_branch_name - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSBitbucketServerTest::test_list_remote_branches_runtime_private_url_rejected - django.db.utils.OperationalError: out of shared memory
ERROR weblate/vcs/tests/test_vcs.py::VCSLocalTest::test_rebase_remote - django.db.utils.OperationalError: out of shared memory
==== 4856 passed, 645 skipped, 9 warnings, 6290 errors in 288.44s (0:04:48) ====
stopping postgresql
waiting for server to shut down....2026-12-19 22:41:41.636 UTC [3783] LOG:  received fast shutdown request
2026-12-19 22:41:41.636 UTC [3783] LOG:  aborting any active transactions
2026-12-19 22:41:41.638 UTC [3783] LOG:  background worker &quot;logical replication launcher&quot; (PID 3792) exited with exit code 1
2026-12-19 22:41:41.642 UTC [3787] LOG:  shutting down
2026-12-19 22:41:41.643 UTC [3787] LOG:  checkpoint starting: shutdown immediate
2026-12-19 22:41:42.147 UTC [3787] LOG:  checkpoint complete: wrote 4138 buffers (25.3%), wrote 31 SLRU buffers; 0 WAL file(s) added, 0 removed, 30 recycled; write=0.056 s, sync=0.277 s, total=0.505 s; sync files=4268, longest=0.001 s, average=0.001 s; distance=500148 kB, estimate=529848 kB; lsn=0/4088C878, redo lsn=0/4088C878
2026-12-19 22:41:42.185 UTC [3783] LOG:  database system is shut down
 done
server stopped</pre>
