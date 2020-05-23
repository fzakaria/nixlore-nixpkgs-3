From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Sat, 23 May 2020 11:41:14 +0000
Message-ID: <87653.c633033715@nixpkgs.nixlore.dev>
In-Reply-To: <87653@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#issuecomment-633033715
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sorixelle correct :+1:

Yeah I noticed that when reading the deno CI trying to add an aarch64 release for non-nix users

---
deno `1.0.2`
New `sha256`: `1sq6a4lph45s6sw4mjyv6p9y60cgfgq98jsyrp81kh32fs0xcqq7`
New `cargoSha256`: `0414s377iqa6rdlgc2d9rjhxbcsjzz0qcp9rva5ykxdw9xbsxv6y`
rustyv8 is still the same version so no changes there, built fine on x86_64 nixos
