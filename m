From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple change to `mkDerivation` to make it hard to accidentally get a huge closure
Date: Tue, 09 Feb 2016 21:56:19 +0000
Message-ID: <12898.c182094808@nixpkgs.nixlore.dev>
In-Reply-To: <12898@nixpkgs.nixlore.dev>
References: <12898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12898#issuecomment-182094808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed the "impure" platforms don't have it split, even on the closure-size branch. Maybe they are rather broken in there, I don't know ATM, and it's no strong point anyway.
