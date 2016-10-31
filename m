From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Mon, 31 Oct 2016 19:02:33 +0000
Message-ID: <16884.c257388326@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-257388326
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Myrl the trailing `config` was used at one point to disambiguate the sub-[module interpretation](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L108-L130).  It does not seems to be necessary now.
