From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.25 problems
Date: Mon, 20 Feb 2017 19:54:37 +0000
Message-ID: <22874.c281168354@nixpkgs.nixlore.dev>
In-Reply-To: <22874@nixpkgs.nixlore.dev>
References: <22874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22874#issuecomment-281168354
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed: gnutls detects during configure-time and then relies on working `getrandom()` call (and then fails on older kernels).  Link: https://gitlab.com/gnutls/gnutls/issues/121
