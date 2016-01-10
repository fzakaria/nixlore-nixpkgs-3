From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sun, 10 Jan 2016 17:20:03 +0000
Message-ID: <12203.c170372411@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-170372411
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I/O, quite certainly... to write all those *.drv files and register them into nix store.

_Personally, I wouldn't store *.drv on drive at all and instead regenerate them on-demand only in memory as IMHO there's little benefit from caching them, but that would be a nontrivial change in nix's core._
