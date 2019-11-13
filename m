From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Wed, 13 Nov 2019 11:17:10 +0000
Message-ID: <73165.r316168806@nixpkgs.nixlore.dev>
In-Reply-To: <73165@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#pullrequestreview-316168806
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Got two hash mismatches:

```
hash mismatch in fixed-output derivation '/nix/store/d8kwrnybxd2cnml708xrags1kgdv7z0m-factorio_alpha_x64-0.17.74.tar.xz':
  wanted: sha256:0qasp5qm3q6zg4l077dpyyg7gx3mm0zszhvi41g95611hzrksrh6
  got:    sha256:1p5zjib46d76ngyfwn593a3mhqn71nz9kyyxfv87z8xkhj5a47jf
hash mismatch in fixed-output derivation '/nix/store/hjr3h3ii5rk0wmxgqgd72433211b4rhz-factorio_alpha_x64-0.17.76.tar.xz':
  wanted: sha256:13ck7sabnl3k8i4cr4hxzschkvlikwzcpd04rf0iv9j89q08dzly
  got:    sha256:1qx86n1y5wc769dbr4ciia08zq45c8dss3i6qzvppnz18fs4b4vr
```

Other than that, builds and runs fine.
