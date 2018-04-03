From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "meta" packages for util-linux, procps, and nettools
Date: Tue, 03 Apr 2018 18:06:58 +0000
Message-ID: <25188.c378343540@nixpkgs.nixlore.dev>
In-Reply-To: <25188@nixpkgs.nixlore.dev>
References: <25188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25188#issuecomment-378343540
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, what about tools like `getconf`, `getent`, `iconv`, `locale` (and possibly others in `glibc.bin`)?

I'm not sure if these are used on Darwin or not, but I've been looking at making a `libc-utils` or similar to handle them for compatibility between glibc/musl, and this seemed the best place for that discussion to start O:).
