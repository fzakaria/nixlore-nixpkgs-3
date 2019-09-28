From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.4.0 -> 2.4.1
Date: Sat, 28 Sep 2019 02:29:49 +0000
Message-ID: <69731.r294616889@nixpkgs.nixlore.dev>
In-Reply-To: <69731@nixpkgs.nixlore.dev>
References: <69731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69731#pullrequestreview-294616889
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests and nix-review pass on x86_64-linux:
```
12 package were build:
buildbot buildbot-full buildbot-ui buildbot-worker python27Packages.buildbot-pkg python27Packages.buildbot-worker python37Packages.buildbot-pkg python37Packages.buildbot-plugins.console-view python37Packages.buildbot-plugins.grid-view python37Packages.buildbot-plugins.waterfall-view python37Packages.buildbot-plugins.wsgi-dashboards python37Packages.buildbot-plugins.www
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
