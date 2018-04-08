From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: init at 0.1.2
Date: Sun, 08 Apr 2018 13:52:38 +0000
Message-ID: <38374.c379552322@nixpkgs.nixlore.dev>
In-Reply-To: <38374@nixpkgs.nixlore.dev>
References: <38374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38374#issuecomment-379552322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38374&attempt_id=70ca473e-be3f-4571-b020-3a37de9914ff)

The following builds were skipped because they don't evaluate on x86_64-darwin: nix-pin

Partial log (click to expand)
```
Cannot nix-instantiate `nix-pin' because:
[31;1merror:[0m attribute 'nix-pin' in selection path 'nix-pin' not found

```
