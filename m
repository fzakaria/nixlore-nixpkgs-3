From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Fri, 03 Nov 2017 09:34:58 +0000
Message-ID: <13625.c341656167@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-341656167
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that [overlays](https://nixos.org/nixpkgs/manual/#chap-overlays) would be the way of choice nowadays, but it would still be good to organize either some catch-all overlay for these or some kind of "directory" with links to user overlays.
