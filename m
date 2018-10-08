From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: 0.11 -> 0.12
Date: Mon, 08 Oct 2018 19:44:09 +0000
Message-ID: <48069.c427956410@nixpkgs.nixlore.dev>
In-Reply-To: <48069@nixpkgs.nixlore.dev>
References: <48069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48069#issuecomment-427956410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48069&attempt_id=6b53d1a6-5bcc-4df5-980b-857a378daabc)

The following builds were skipped because they don't evaluate on x86_64-darwin: v4l2loopback

Partial log (click to expand)
```
Cannot nix-instantiate `v4l2loopback' because:
error: attribute 'v4l2loopback' in selection path 'v4l2loopback' not found

```
