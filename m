From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang doesn't provide symlink from gcc to clang
Date: Mon, 28 Aug 2017 19:57:02 +0000
Message-ID: <28647.c325461973@nixpkgs.nixlore.dev>
In-Reply-To: <28647@nixpkgs.nixlore.dev>
References: <28647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28647#issuecomment-325461973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't expect that to be a good default.  Commands that don't need specifically gcc would better use `cc` or `$CC`.  EDIT: to be clear, this is the same on Linux just as on Darwin.
