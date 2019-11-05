From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synthv1: 0.9.10 -> 0.9.11
Date: Tue, 05 Nov 2019 09:39:51 +0000
Message-ID: <72691.r311604480@nixpkgs.nixlore.dev>
In-Reply-To: <72691@nixpkgs.nixlore.dev>
References: <72691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72691#pullrequestreview-311604480
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could use some qt love

```
[nix-shell:/home/jon/.cache/nix-review/pr-72691]$ ./results/synthv1/bin/synthv1_jack --help
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
@worldofpeace
