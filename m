From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice Spreadsheet crashes while try to set border to cell(s)
Date: Sat, 02 Jan 2016 13:26:43 +0000
Message-ID: <12069.c168390954@nixpkgs.nixlore.dev>
In-Reply-To: <12069@nixpkgs.nixlore.dev>
References: <12069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12069#issuecomment-168390954
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your system libs different that my..
for example my glibc is 2.21
(gdb) backtrace 
#0  0x00007f160f220cc8 in pthread_cond_timedwait@@GLIBC_2.3.2 () from /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libpthread.so.0

What version of your glibc?
