From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm, vkquake: enable userdirs support
Date: Sat, 14 Apr 2018 21:53:33 +0000
Message-ID: <38950.c381363157@nixpkgs.nixlore.dev>
In-Reply-To: <38950@nixpkgs.nixlore.dev>
References: <38950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38950#issuecomment-381363157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38950&attempt_id=6df9a16f-612a-4780-8c95-8b372c10aefd)

Attempted: vkquake

The following builds were skipped because they don't evaluate on aarch64-linux: quakespasm,

Partial log (click to expand)
```
Cannot nix-instantiate `quakespasm,' because:
[31;1merror:[0m attribute 'quakespasm,' in selection path 'quakespasm,' not found

/nix/store/rk1ldrjrlbq272lq1d6q0lxj4zxmrzq5-vkquake-0.97.3
```
