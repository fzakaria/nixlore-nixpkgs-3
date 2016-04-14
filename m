From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glib-alike packages with lib/pkgname/include/pkgnameconfig.h are splitted the wrong way
Date: Thu, 14 Apr 2016 06:38:44 +0000
Message-ID: <14673.c209783052@nixpkgs.nixlore.dev>
In-Reply-To: <14673@nixpkgs.nixlore.dev>
References: <14673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14673#issuecomment-209783052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From this it's not clear to me what you've found out. I _had_ been puzzled why the packages insist on putting these headers into `--libdir`, but these headers seemed small enough for me not to try to override that default.
