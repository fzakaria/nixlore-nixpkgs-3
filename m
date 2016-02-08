From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Mon, 08 Feb 2016 19:46:24 +0000
Message-ID: <12551.c181536941@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-181536941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess git itself has to be build with the appropriate gnupg version...

It isn't built with gnupg. I assume git only uses the command-line interface of gnupg, and most commands (and people) don't need gnupg support in git anyway, so that seems fine to me.
