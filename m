From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sat, 25 Nov 2017 23:51:49 +0000
Message-ID: <32052.c346973973@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-346973973
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you are on Linux 2.6.32, the `master` branch is not going to work for you because it contains glibc 2.26 which requires Linux 3.2. You will have to stay with `release-17.09` (and may find some fixes for the hash mismatch or dead source errors in `master` branch).
