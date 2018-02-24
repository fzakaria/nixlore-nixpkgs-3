From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwm-ng: fix build error with gcc7
Date: Sat, 24 Feb 2018 08:53:44 +0000
Message-ID: <35431.c368212683@nixpkgs.nixlore.dev>
In-Reply-To: <35431@nixpkgs.nixlore.dev>
References: <35431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35431#issuecomment-368212683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35431&attempt_id=f0e8b374-5961-4d3e-8286-857502c489c5)

Partial log (click to expand)
```
[31;1merror:[0m attribute 'bwm-ng' in selection path 'bwm-ng' not found
```
