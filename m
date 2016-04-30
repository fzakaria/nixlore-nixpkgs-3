From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Manual: rephrase definition for indented strings
Date: Sat, 30 Apr 2016 13:35:07 +0000
Message-ID: <15086.c215963592@nixpkgs.nixlore.dev>
In-Reply-To: <15086@nixpkgs.nixlore.dev>
References: <15086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15086#issuecomment-215963592
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup, I get the same error...

$ time nix-build /etc/nixos/nixpkgs/nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/zwphwyd8d0c3cqxpwrfdqnyqks2fb0rk-options-db.xml.drv
  /nix/store/0s2q1sb94g96vi70ymf604610h2hxg7a-nixos-manual.drv
building path(s) ‘/nix/store/ksjryp29yplcq2p70xl02c4sjx7azzkh-options-db.xml’
building path(s) ‘/nix/store/vrs541a2n0dgwsy4q3wm201m4rki18m7-nixos-manual’
manual.xml:9: element partintro: Relax-NG validity error : Did not expect element partintro there
manual.xml:9: element para: Relax-NG validity error : Did not expect element para there
manual.xml:5: element section: Relax-NG validity error : Did not expect element section there
manual.xml:5: element section: Relax-NG validity error : Element chapter has extra content: section
manual.xml:5: element part: Relax-NG validity error : Element part failed to validate content
manual.xml fails to validate
builder for ‘/nix/store/0s2q1sb94g96vi70ymf604610h2hxg7a-nixos-manual.drv’ failed with exit code 3
error: build of ‘/nix/store/0s2q1sb94g96vi70ymf604610h2hxg7a-nixos-manual.drv’ failed
