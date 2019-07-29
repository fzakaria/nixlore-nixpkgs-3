From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 7.9 -> 7.11
Date: Mon, 29 Jul 2019 20:15:05 +0000
Message-ID: <65568.r268014689@nixpkgs.nixlore.dev>
In-Reply-To: <65568@nixpkgs.nixlore.dev>
References: <65568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65568#pullrequestreview-268014689
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i try to run this, i get:
```
[nix-shell:~/.cache/nix-review/pr-65568]$ ./results/gpxsee/bin/gpxsee
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

Perhaps use wrapQtAppsHook?
