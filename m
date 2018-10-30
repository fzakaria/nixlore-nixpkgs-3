From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 30 Oct 2018 17:26:15 +0000
Message-ID: <20649.c434395057@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-434395057
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 thx for the ref. In these cases it seems we have no other option than to use a mutable folder like ~/.julia?

Re: non-determinsim, I agree it's a julia problem, and while I'd love to see an idiomatic nix solution, it seems like for the time being we have to either compromise on 1) using git sha instead of binary sha for nix store or 2) use mutable directory
