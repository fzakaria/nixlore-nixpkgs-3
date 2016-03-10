From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive pygmentex package has a Python 2 script that does not work
Date: Thu, 10 Mar 2016 15:54:17 +0000
Message-ID: <10885.c194918601@nixpkgs.nixlore.dev>
In-Reply-To: <10885@nixpkgs.nixlore.dev>
References: <10885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10885#issuecomment-194918601
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @vcunat

Maybe while a good solution is not engineered, a package for `pygmentex` without the TeX stuff can be added to `nixpkgs`. It would contain the binary with support for the needed Python dependencies.

What do you think?
