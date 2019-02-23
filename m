From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Sat, 23 Feb 2019 08:24:47 +0000
Message-ID: <50866.c466628707@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-466628707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would break other packages that assumes we have it

Well, better than breaking glibc build already :-)  It's why I meant it as a temporary workaround.  The "assumes we have it" part won't be portable to non-glibc anyway, but perhaps those don't need it or something...
