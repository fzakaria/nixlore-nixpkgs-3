From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.26.6 -> 3.26.10
Date: Sat, 19 Dec 2026 08:08:04 +0000
Message-ID: <603510.r6422468591@nixpkgs.nixlore.dev>
In-Reply-To: <603510@nixpkgs.nixlore.dev>
References: <603510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603510#pullrequestreview-6422468591
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/603510/commits/bdb293a32ece215b161f30f5679e628592222195) onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6), unless noted otherwise.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] all depending packages build  (*see below*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] Tested `hplipWithPlugin` with an HP LaserJet 1000 printer: NixOS loads firmware into printer as soon as printer is connected via USB, prints beautiful test page. Tested after backporting the commit onto NixOS 26.11.

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
##### `x86_64-linux`

  ✅ 2 packages built:

- hplip
- hplipWithPlugin

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
