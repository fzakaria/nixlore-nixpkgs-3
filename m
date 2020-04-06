From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 0.99.0 -> 1.0.0
Date: Mon, 06 Apr 2020 22:45:15 +0000
Message-ID: <84306.r388669973@nixpkgs.nixlore.dev>
In-Reply-To: <84306@nixpkgs.nixlore.dev>
References: <84306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84306#pullrequestreview-388669973
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/84306
1 package marked as broken and skipped:
blsd

10 packages failed to build:
fritzing gitAndTools.git-annex-metadata-gui jucipp julia julia_07 julia_11 julia_13 python37Packages.git-annex-adapter python38Packages.git-annex-adapter subsurface

61 packages built:
akregator amarok amp cargo-raze cargo-update dolphin dragon git-series gitAndTools.gitstatus gitfs gitg gitless gnome-builder libgit2-glib haskellPackages.gi-ggit kate kde-cli-tools kdeApplications.dolphin-plugins kdeApplications.kdepim-addons kig kmail kdeApplications.kmail-account-wizard kompare ktouch kdeApplications.pim-data-exporter kdeApplications.rocs libsForQt5.ktexteditor kdeplasma-addons kdev-php kdev-python kdevelop kdevelop-unwrapped kexi kile kmenuedit krohnkite kwin-tiling libgit2 plasma5.khotkeys pantheon.elementary-code pantheon.elementary-files pharo pharo-launcher pharo-spur32 pharo-spur64 plasma-desktop plasma-workspace powerdevil systemsettings powerline-rs python37Packages.powerline python37Packages.pygit2 python38Packages.powerline python38Packages.pygit2 sourcehut.gitsrht sourcehut.listssrht sourcehut.mansrht stagit swift wacomtablet zsh-powerlevel10k
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
