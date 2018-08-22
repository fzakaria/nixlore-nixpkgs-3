From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilities in ghostscript and imagemagick
Date: Wed, 22 Aug 2018 16:12:49 +0000
Message-ID: <45458.c415089231@nixpkgs.nixlore.dev>
In-Reply-To: <45458@nixpkgs.nixlore.dev>
References: <45458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45458#issuecomment-415089231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a suspicion, that the same problem might be present in, among others:
>
> GIMP
> Zathura
> some CUPS filters
> Evince


As a protective measure, one can wrap these packages with firejail. See also #45469.
