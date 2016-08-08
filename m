From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Mon, 08 Aug 2016 15:21:50 +0000
Message-ID: <17494.c238271528@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-238271528
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Gentoo Linux I usually mount `/tmp` as a `tmpfs` file system, and it is used for building most of the packages. For particular packages which demand too much space I set a per package environment variable `PORTAGE_TMPDIR` which is used to build that package.

Maybe something in this line can be figured out for NixOS too.
