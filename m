From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Wed, 06 Jun 2018 14:08:24 +0000
Message-ID: <41537.c395081740@nixpkgs.nixlore.dev>
In-Reply-To: <41537@nixpkgs.nixlore.dev>
References: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537#issuecomment-395081740
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crossSystem vs localSystem: "build musl-native or cross-compile to musl using glibc tools".

I'm shocked that coreutils isn't building--looks like something indeed is rather wrong with cross wrapper and indeed the compiler isn't finding anything it should (and used to!).  Will look into this...
