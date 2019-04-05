From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: Sys.which function fails
Date: Fri, 05 Apr 2019 00:47:27 +0000
Message-ID: <58963.c480112202@nixpkgs.nixlore.dev>
In-Reply-To: <58963@nixpkgs.nixlore.dev>
References: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480112202
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This is where the `@WHICH@` string will be replaced during buildPhase.](https://github.com/wch/r-source/blob/tags/R-3-5-1/share/make/basepkg.mk#L76)
