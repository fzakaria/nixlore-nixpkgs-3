From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtractor: 0.9.8 -> 0.9.9
Date: Tue, 06 Aug 2019 00:33:50 +0000
Message-ID: <66132.r271066189@nixpkgs.nixlore.dev>
In-Reply-To: <66132@nixpkgs.nixlore.dev>
References: <66132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66132#pullrequestreview-271066189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be broken, needs wrapQtAppsHook

```
[nix-shell:~/.cache/nix-review/pr-66132]$ ./results/qtractor/bin/qtractor --help
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
