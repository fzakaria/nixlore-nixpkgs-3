From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC Static linking does not work
Date: Wed, 16 Jul 2014 10:22:29 +0000
Message-ID: <3193.c49146749@nixpkgs.nixlore.dev>
In-Reply-To: <3193@nixpkgs.nixlore.dev>
References: <3193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3193#issuecomment-49146749
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codygman: the key thing was that statically linking _glibc_ might be a problem, as far as I understood the post. For the other libraries it should be fine, I think, and increasing portability.
