From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix cross builds on Darwin
Date: Tue, 26 Feb 2019 19:45:08 +0000
Message-ID: <56417.c467584874@nixpkgs.nixlore.dev>
In-Reply-To: <56417@nixpkgs.nixlore.dev>
References: <56417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56417#issuecomment-467584874
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your thoughts on the future goals, I will keep this in mind for later cross-toolchain work.

Also, I’ll just leave this here as a reference for later: macOS natively ships with a `/usr/bin/localedef` tool. Its arguments are not fully compatible with glibc’s version, but from the manpage, it appears to fulfil a similar purpose. But it may be the better option to properly cross-compile glibc’s own `localedef`.
