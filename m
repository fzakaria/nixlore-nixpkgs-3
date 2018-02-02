From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.1 -> 1.1.2
Date: Fri, 02 Feb 2018 12:02:33 +0000
Message-ID: <34516.c362568670@nixpkgs.nixlore.dev>
In-Reply-To: <34516@nixpkgs.nixlore.dev>
References: <34516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34516#issuecomment-362568670
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already mentioned in #26829 (@Mic92 @ttuegel), this still fails in the same way if you don't have qt installed:

```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
Reinstalling the application may fix this problem.
[1]    29246            result/bin/tiled
```

Is this a known qt issue or can this be avoided? Packages in nixpkgs should bring all dependencies with them.
