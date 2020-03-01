From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Sun, 01 Mar 2020 04:25:19 +0000
Message-ID: <79793.c593052138@nixpkgs.nixlore.dev>
In-Reply-To: <79793@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#issuecomment-593052138
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv` builds successfully with glibc 2.31 and LTO enabled, so I removed the commit that disables it on ARM.
