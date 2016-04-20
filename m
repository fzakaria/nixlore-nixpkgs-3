From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation broken since using multiple outputs
Date: Wed, 20 Apr 2016 15:10:05 +0000
Message-ID: <14817.c212469458@nixpkgs.nixlore.dev>
In-Reply-To: <14817@nixpkgs.nixlore.dev>
References: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817#issuecomment-212469458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm convinced `foo.crossDrv.outName` works fine, but the other doesn't. (Anyway, I don't yet have a use case for the other way. It's possible the `force*` functions still do something on them.)
