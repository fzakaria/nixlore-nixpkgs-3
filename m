From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Fri, 06 Mar 2020 18:15:47 +0000
Message-ID: <79793.c595894378@nixpkgs.nixlore.dev>
In-Reply-To: <79793@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#issuecomment-595894378
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this shouldn't break anything any more than it already is.

Just so everything is clear, these are the required next steps:

1. Merge #80497 
2. Wait for Hydra to build new bootstrap tarballs
3. Upload new bootstrap tarballs to tarball.nixos.org
4. Create a new PR that updates nixpkgs to use the new tarballs
