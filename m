From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Sat, 12 Oct 2019 22:19:27 +0000
Message-ID: <69584.c541366000@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#issuecomment-541366000
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 build has been broken for around 3 months now: https://hydra.nixos.org/job/nixpkgs/trunk/kicad.aarch64-linux/all?page=1

Perhaps it would be okay to just mark the package with `broken = stdenv.isAarch64`. If you want to fix it on aarch64 that would be great too. Perhaps you could try applying for https://github.com/nix-community/aarch64-build-box .
