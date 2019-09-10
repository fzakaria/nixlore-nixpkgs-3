From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc cross aarch64-linux fails to build with gcc 8
Date: Tue, 10 Sep 2019 06:23:54 +0000
Message-ID: <68395.c529789603@nixpkgs.nixlore.dev>
In-Reply-To: <68395@nixpkgs.nixlore.dev>
References: <68395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68395#issuecomment-529789603
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we can [patch it](https://sourceware.org/git/?p=glibc.git;a=commit;h=780684eb04298977bc411ebca1eadeeba4877833) for 19.09 and [upgrade](https://github.com/NixOS/nixpkgs/pull/66528) for master.  _I haven't tested either for this bug so far._
