From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install python3.6-pelican-3.7.1 -- hash mismatch
Date: Fri, 08 Dec 2017 16:34:48 +0000
Message-ID: <31130.c350308479@nixpkgs.nixlore.dev>
In-Reply-To: <31130@nixpkgs.nixlore.dev>
References: <31130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31130#issuecomment-350308479
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A python.pkgs.pelican.src --check` fetches fine on both master and 17.09 so closing.
