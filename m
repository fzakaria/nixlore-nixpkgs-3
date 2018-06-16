From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.6.1 -> 0.6.3
Date: Sat, 16 Jun 2018 11:58:20 +0000
Message-ID: <42090.c397807549@nixpkgs.nixlore.dev>
In-Reply-To: <42090@nixpkgs.nixlore.dev>
References: <42090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42090#issuecomment-397807549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42090&attempt_id=c5565924-6922-4efe-b363-09e530609666)

The following builds were skipped because they don't evaluate on aarch64-linux: mbga

Partial log (click to expand)
```
Cannot nix-instantiate `mbga' because:
error: attribute 'mbga' in selection path 'mbga' not found

```
