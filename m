From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refresh LinPhone ecosystem
Date: Sun, 24 Nov 2019 19:50:21 +0000
Message-ID: <74043.rc349942920@nixpkgs.nixlore.dev>
In-Reply-To: <74043.rc349940969@nixpkgs.nixlore.dev>
References: <74043@nixpkgs.nixlore.dev> <74043.rc349940969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74043#discussion_r349942920
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bctoolbox/default.nix b/pkgs/development/libraries/bctoolbox/default.nix
> @@ -1,19 +1,23 @@
> -{stdenv, fetchFromGitHub, cmake, mbedtls, bcunit, srtp}:

No, `srtp` just wasn't used by bctoolbox. It's an an input for mediastreamer2 though.
