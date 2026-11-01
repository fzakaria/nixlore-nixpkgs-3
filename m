From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googlesans{-static}: init at 14.000, googlesans-flex: init at 6.000
Date: Sun, 01 Nov 2026 10:18:07 +0000
Message-ID: <572304.rc4435220556@nixpkgs.nixlore.dev>
In-Reply-To: <572304.patch.eda79c25f634@nixpkgs.nixlore.dev>
References: <572304@nixpkgs.nixlore.dev> <572304.patch.eda79c25f634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572304#discussion_r4435220556
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101101807.M77zDfQmw1kzBTErlbJlqhrKH2g3xuBoWeGu3qHpF2Q@z>

> diff --git a/pkgs/by-name/go/googlesans-static/package.nix b/pkgs/by-name/go/googlesans-static/package.nix

I think it's preferred ti put package like this in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix).
