From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eagle: 9.5.0 -> 9.5.1
Date: Tue, 22 Oct 2019 02:34:35 +0000
Message-ID: <71549.r304941509@nixpkgs.nixlore.dev>
In-Reply-To: <71549@nixpkgs.nixlore.dev>
References: <71549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71549#pullrequestreview-304941509
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs some qt love

```
[nix-shell:/home/jon/.cache/nix-review/pr-71549]$ ./results/eagle/bin/eagle --help
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
