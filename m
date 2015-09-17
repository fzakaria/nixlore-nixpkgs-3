From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some packages have bad name/version
Date: Thu, 17 Sep 2015 10:49:34 +0000
Message-ID: <9771.c141041414@nixpkgs.nixlore.dev>
In-Reply-To: <9771@nixpkgs.nixlore.dev>
References: <9771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9771#issuecomment-141041414
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ebzzry: these are issues in the way the individual packages are named. Version starts at the first dash followed by a digit; qemu renamed in ab295420c.

As for the ruby problem, this is how `buildRubyGem` composes names. It will be best when some ruby users will decide a better way. /cc @cstrahan, @pSub, @pikajude (judging by recent logs).
