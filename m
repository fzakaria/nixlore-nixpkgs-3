From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: MetadataCheck related build failures
Date: Sun, 27 Dec 2026 11:38:14 +0000
Message-ID: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227113814.nqrmXCw5ukwLjOF71NV60LkMCwcqEKQ6p_5W9t_A8Bo@z>

`pythonMetadataCheckHook` makes packages fail if `pname`/`version` mismatch compared to what is referenced in `.dist-info`. This can be fixed either by correcting our derivation info (which could include moving the package) or setting `dontCheckPythonMetadata` as a last resort.

- [ ] beancount-ing-diba
- [ ] better-adb-sync
- [ ] clickable #608083
- [x] cmake-format #607566
- [ ] cmake-lint
- [ ] creds
- [ ] cyclonedx-python
- [ ] das
- [ ] dhcpig
- [x] everest-mons #607361
- [ ] flashback
- [ ] gato
- [ ] gdtoolkit_3
- [ ] git-buildpackage
- [ ] git-privacy
- [x] gitlint #607565
- [x] interactive-html-bom #608016
- [x] isd #607351
- [ ] jelly
- [x] jellyfish #608060
- [ ] kb
- [ ] knockpy
- [ ] lasuite-docs https://github.com/NixOS/nixpkgs/pull/608354
- [ ] lenovo-legion
- [ ] lesspass-cli
- [ ] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- [ ] matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- [ ] matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- [ ] mcp-reva
- [ ] mcuboot-imgtool #608425
- [ ] mdslides
- [ ] minijail-tools
- [ ] mud
- [ ] nagiosPlugins.check_openvpn
- [ ] nvmet-cli
- [ ] osc-cli
- [x] pq-cli #607478
- [ ] precice-config-visualizer
- [ ] pyp
- [ ] pypi-mirror
- [x] python3Packages.discogs-client #607330
- [ ] python3Packages.django-postgresql-netfields
- [ ] python3Packages.dmenu-python
- [x] python3Packages.finufft https://github.com/NixOS/nixpkgs/pull/607325
- [ ] python3Packages.grammalecte
- [ ] python3Packages.gdb-pt-dump
- [ ] python3Packages.kbcstorage
- [ ] python3Packages.mkdocs-build-plantuml-plugin
- [ ] python3Packages.libasyncns
- [ ] python3Packages.libsixel
- [ ] python3Packages.linode-api
- [x] python3Packages.lrcalc-python #607362
- [ ] python3Packages.permissionedforms
- [ ] python3Packages.pex-entysec
- [ ] python3Packages.pijuice
- [ ] python3Packages.powerline
- [ ] python3Packages.pydigiham
- [ ] python3Packages.pysensors
- [ ] python3Packages.pytun
- [ ] python3Packages.qreactor
- [ ] python3Packages.remctl
- [x] python3Packages.reprshed https://github.com/NixOS/nixpkgs/pull/608632
- [ ] python3Packages.rgpio
- [ ] python3Packages.seccomp
- [ ] python3Packages.simple-websocket-server
- [ ] python3Packages.swi-tools
- [ ] python3Packages.tcxparser
- [ ] python3Packages.tinyobjloader-py
- [x] python3Packages.usbtmc https://github.com/NixOS/nixpkgs/pull/608046
- [ ] pywalfox-native
- [ ] q-text-as-data
- [ ] remote-exec
- [x] rfc-bibtex
- [ ] rsstail-py
- [x] rvgl-launcher #608164
- [ ] sc-controller_1
- [ ] see
- [ ] sherlock
- [ ] shira
- [ ] smbclient-ng
- [ ] snapper-gui
- [ ] spoof-mac
- [ ] targetcli-fb
- [ ] terraform-iam-policy-validator
- [ ] timew-sync-client
- [ ] tractor
- [ ] trak
- [ ] tuir
- [x] twitch-chat-downloader #608094
- [ ] uchecker
- [x] uefi-firmware-parser #607930
- [ ] unicode-paracode
- [x] vimPlugins.ranger-nvim #607165
- [ ] waagent
- [ ] world-serpant-search
- [ ] xxh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608011
