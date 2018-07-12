From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Thu, 12 Jul 2018 09:59:19 +0000
Message-ID: <42407.c404459296@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-404459296
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can (or should) cross compile coreutils with mingw. As far as I know only cygwin is supported by coreutils.
