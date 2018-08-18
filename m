From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.5.11 -> 2.6.0
Date: Sat, 18 Aug 2018 01:46:13 +0000
Message-ID: <44779.r147415782@nixpkgs.nixlore.dev>
In-Reply-To: <44779@nixpkgs.nixlore.dev>
References: <44779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44779#pullrequestreview-147415782
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Hasn't been successful for a while on Darwin](https://hydra.nixos.org/job/nixpkgs/trunk/freeciv.x86_64-darwin#tabs-status) [And won't be tested for another while](https://github.com/NixOS/nixpkgs/commit/6127ec1665cb99c9ecb5a31ae040f7942e007eaa)

Verified to work and start on NixOS using:

```
nix-build -A freeciv -A freeciv_gtk
```

Both versions start. Cannot playtest or I will get hooked 😉.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
