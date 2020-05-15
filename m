From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.14.2 -> 1.14.3
Date: Fri, 15 May 2020 16:31:44 +0000
Message-ID: <87851.c629357548@nixpkgs.nixlore.dev>
In-Reply-To: <87851@nixpkgs.nixlore.dev>
References: <87851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87851#issuecomment-629357548
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems no new failures, mainly not related to the Go update IMO.

nixpkgs-review pr results:

7 package marked as broken and skipped:
dcrd dcrwallet meguca packetbeat packetbeat6 rkt storebrowse

43 package failed to build:
aerc bat-extras.prettybat bazel-remote bazel-watcher coyim datadog-agent deepin.dbus-factory deepin.dde-api deepin.dde-control-ce$
ter deepin.dde-daemon deepin.dde-dock deepin.dde-file-manager deepin.dde-kwin deepin.dde-launcher deepin.dde-session-ui deepin.de$
pin-desktop-base deepin.deepin-desktop-schemas deepin.deepin-wallpapers deepin.go-dbus-generator deepin.startdde dep2nix gocryptf$
 gvisor hound imgproxy minishift onionshare onionshare-gui out-of-tree pond prometheus-varnish-exporter syncthing-gtk python37Pac$
ages.jupyter-repo2docker python38Packages.jupyter-repo2docker qmk_firmware sourcehut.buildsrht sourcehut.gitsrht sourcehut.hgsrht
styx vimPlugins.YouCompleteMe xmloscopy ycmd zoxide

773 package built
