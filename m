From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: bash-4.3-p42 sha256sum wrong?
Date: Fri, 11 Dec 2015 09:32:23 +0000
Message-ID: <11475.c163886249@nixpkgs.nixlore.dev>
In-Reply-To: <11475@nixpkgs.nixlore.dev>
References: <11475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11475#issuecomment-163886249
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley: nixos-\* channels aren't meant for darwin. If you want binaries for darwin from nixos.org, use nixpkgs-unstable. (You also don't seem to be interested in the closure-size branch, which is what's discussed in this particular ticket.) Maybe there are (still) unofficial sources with fresher binaries http://comments.gmane.org/gmane.linux.distributions.nixos/15108. There's just a single Mac Mini in the official build farm ;-)
