From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsbeuter: add expression
Date: Sat, 29 Jun 2013 12:08:14 +0000
Message-ID: <655.c20228880@nixpkgs.nixlore.dev>
In-Reply-To: <655@nixpkgs.nixlore.dev>
References: <655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/655#issuecomment-20228880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's libiconv that seems to be missing, not libintl. But it's strange to see that on Linux, it seems more likely that the "-lintl" flag should be deleted.
