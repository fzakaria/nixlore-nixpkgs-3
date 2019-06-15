From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak-builder: 1.0.6 -> 1.0.7
Date: Sat, 15 Jun 2019 23:26:24 +0000
Message-ID: <62413.r250209964@nixpkgs.nixlore.dev>
In-Reply-To: <62413@nixpkgs.nixlore.dev>
References: <62413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62413#pullrequestreview-250209964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Added installed scripts and they pass:
```
nix-build '<nixpkgs/nixos/tests/flatpak-builder.nix>'
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
