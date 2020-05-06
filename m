From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.watchdog: 0.9.0 -> 0.10.2
Date: Wed, 06 May 2020 17:26:43 +0000
Message-ID: <86625.r406831338@nixpkgs.nixlore.dev>
In-Reply-To: <86625@nixpkgs.nixlore.dev>
References: <86625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86625#pullrequestreview-406831338
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/86625
4 package failed to build:
hovercraft python37Packages.Nikola spyder topydo

53 package built:
buildbot buildbot-full buildbot-ui datasette devpi-client devpi-server maestral maestral-gui markdown-pp pympress python27Packages.easywatch python27Packages.hupper python27Packages.lektor python27Packages.pytest-watch python27Packages.staticjinja python27Packages.watchdog python37Packages.cornice python37Packages.easywatch python37Packages.hupper python37Packages.lektor python37Packages.pyjade python37Packages.pyramid python37Packages.pyramid_beaker python37Packages.pyramid_chameleon python37Packages.pyramid_exclog python37Packages.pyramid_hawkauth python37Packages.pyramid_jinja2 python37Packages.pyramid_mako python37Packages.pyramid_multiauth python37Packages.pytest-watch python37Packages.sentry-sdk python37Packages.staticjinja python37Packages.watchdog python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui python38Packages.cornice python38Packages.easywatch python38Packages.hupper python38Packages.lektor python38Packages.pyjade python38Packages.pyramid python38Packages.pyramid_beaker python38Packages.pyramid_chameleon python38Packages.pyramid_exclog python38Packages.pyramid_hawkauth python38Packages.pyramid_jinja2 python38Packages.pyramid_mako python38Packages.pyramid_multiauth python38Packages.pytest-watch python38Packages.staticjinja python38Packages.watchdog streamlit
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
