From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Mon, 28 Mar 2016 09:54:45 +0000
Message-ID: <9682.c202325791@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-202325791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally want my dev projects to use versions independent of each other and independent of channels or the version my system uses, so that `nix-channel --update` won't break them, but obviously different people want different things.

Still, it would seem nice if `nix-channel` got better in this, e.g. the way you propose. Currently `nix-env` does respond in a similar way, but it seems a bit ad-hoc. Different commands react in different ways with respect to channel selection.
