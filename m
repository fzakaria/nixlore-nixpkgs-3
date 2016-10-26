From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Wed, 26 Oct 2016 17:07:04 +0000
Message-ID: <19895.c256414291@nixpkgs.nixlore.dev>
In-Reply-To: <19895@nixpkgs.nixlore.dev>
References: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895#issuecomment-256414291
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could override `libiconv.dev` to only contain `include/iconv.h` and not other headers, or some similar hack.
