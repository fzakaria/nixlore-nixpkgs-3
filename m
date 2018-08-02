From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Thu, 02 Aug 2018 01:51:01 +0000
Message-ID: <42846.c409779353@nixpkgs.nixlore.dev>
In-Reply-To: <42846@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#issuecomment-409779353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42846&attempt_id=f40662ee-a19f-4a6f-bc50-0979555e615e)

The following builds were skipped because they don't evaluate on x86_64-darwin: gdm

Partial log (click to expand)
```
Cannot nix-instantiate `gdm' because:
[31;1merror:[0m attribute 'gdm' in selection path 'gdm' not found

```
