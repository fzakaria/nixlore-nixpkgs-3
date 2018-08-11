From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 13:34:42 +0000
Message-ID: <44882.c412275454@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412275454
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @timokau I'm sorry, but my time was only enough to update the version :expressionless:
**crawl_purify.patch** changes **SQLITE_INCLUDE_DIR**  in **/crawl-ref/source/Makefile**
It also changes **/crawl-ref/source/util/find_font** script (**FONTDIRS** value, **find** now has an **-L** flag)
