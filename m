From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdfview: 0.4.16 -> 0.4.18
Date: Tue, 06 Aug 2019 00:35:45 +0000
Message-ID: <66137.r271066563@nixpkgs.nixlore.dev>
In-Reply-To: <66137@nixpkgs.nixlore.dev>
References: <66137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66137#pullrequestreview-271066563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be broken, needs wrapQtAppsHook

```
[nix-shell:~/.cache/nix-review/pr-66137]$ ./results/qpdfview/bin/qpdfview --help
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
