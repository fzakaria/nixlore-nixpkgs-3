From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Tue, 11 Feb 2020 04:32:59 +0000
Message-ID: <79793.c584474500@nixpkgs.nixlore.dev>
In-Reply-To: <79793@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#issuecomment-584474500
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the URLs to point to Hydra. The busybox `sha256` does not match if I use the value obtained from Hydra or manual `sha256sum`. I fixed the armv7l one by TOFU but the others are still incorrect.

gcc in the bootstrap tarball is nonfunctional because it is missing libssp.
