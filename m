From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.22.0-r1 -> 3.29.0-r1 + sqlite fix
Date: Wed, 23 Oct 2019 00:37:18 +0000
Message-ID: <71711.r305580232@nixpkgs.nixlore.dev>
In-Reply-To: <71711@nixpkgs.nixlore.dev>
References: <71711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71711#pullrequestreview-305580232
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (21 failures on master)
diff LGTM
no regressions

```
[42 built (9 failed), 721 copied (5320.5 MiB), 1681.9 MiB DL]
error: build of '/nix/store/paa8xfkv98ab2yyxxg2l3n31xy0gmddj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71711
2 package are marked as broken and were skipped:
linuxPackages_hardkernel_4_14.wireguard linuxPackages_hardkernel_latest.wireguard

21 package failed to build:
calibre cozy deepin.dde-file-manager deepin.deepin-terminal deepin.deepin-wm gitAndTools.git-annex-metadata-gui python27Packages.apsw python27Packages.peewee python37Packages.apsw python37Packages.git-annex-adapter python37Packages.peewee python38Packages.SQLAlchemy-ImageAttach python38Packages.alot python38Packages.apsw python38Packages.git-annex-adapter python38Packages.magic-wormhole python38Packages.magic-wormhole-transit-relay python38Packages.peewee python38Packages.pip2nix s3ql sqlite-web

121 package were build:
acpica-tools acpidump-all afew alot armadillo astroid bup conkeror-unwrapped coreboot-utils cpp-hocon deepin.dde-control-center deepin.deepin-image-viewer deepin.deepin-menu deepin.deepin-screenshot deepin.deepin-shortcut-viewer deepin.qt5dxcb-plugin deepin.qt5integration dropbox dropbox-cli dumb-init elmPackages.elm-format facter firefox-bin-unwrapped firefox-esr-68-unwrapped friture gdcm giac giac-with-xcas gitAndTools.gitAnnex gitRepo gitlab-runner gmailieer gmic gnome-keysign groonga haskellPackages.notmuch health-check html-xml-utils icingaweb2 imagemagick7 imagemagick7Big imagemagick7_light intel-media-driver ipe ipv6calc janet jmol joker josm kodelife ktlint leatherman liblockfile libmesode libplacebo libwhereami linuxPackages-libre.wireguard linuxPackages.wireguard linuxPackages_4_14.wireguard linuxPackages_4_4.wireguard linuxPackages_4_9.wireguard linuxPackages_5_2.wireguard linuxPackages_5_3.wireguard linuxPackages_hardened.wireguard linuxPackages_latest-libre.wireguard linuxPackages_latest_hardened.wireguard linuxPackages_latest_xen_dom0.wireguard linuxPackages_testing_bcachefs.wireguard linuxPackages_testing_hardened.wireguard linuxPackages_xen_dom0.wireguard lockfileProgs logcheck lsp-plugins lttng-tools magic-wormhole mate.caja-dropbox monkeysphere muchsync nauty neomutt notmuch notmuch-addrlookup notmuch-mutt openmolcas openxray paperless phpPackages-unit.phpcbf phpPackages-unit.phpcs php72Packages.phpcbf php72Packages.phpcs php73Packages-unit.phpcbf php73Packages-unit.phpcs phpPackages.phpcbf phpPackages.phpcs pipenv plex plexRaw polymake postgresqlPackages.pgroonga profanity pulseeffects python27Packages.SQLAlchemy-ImageAttach python27Packages.Wand python27Packages.notmuch python27Packages.pip2nix python37Packages.SQLAlchemy-ImageAttach python37Packages.Wand python37Packages.magic-wormhole-transit-relay python37Packages.notmuch python37Packages.pip2nix python38Packages.Wand python38Packages.notmuch racket racket-minimal texmaker tflint vapoursynth vapoursynth-editor vapoursynth-mvtools waon wireguard-tools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
