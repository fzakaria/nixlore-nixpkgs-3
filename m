From: "ne0phyte" <ne0phyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-gcc-libc: binutils 2.25->2.26, gcc 4.8.4->5.3.0, avr-libc 1.8.1->2.0
Date: Fri, 01 Apr 2016 17:11:28 +0000
Message-ID: <14332.c204474502@nixpkgs.nixlore.dev>
In-Reply-To: <14332@nixpkgs.nixlore.dev>
References: <14332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14332#issuecomment-204474502
X-GitHub-Login: ne0phyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `--silent` flags and updated the commit. I didn't test all resulting binaries, but I was able to build a couple of personal projects, including one targeting a previously unsupported Atmel MCU, so it seems to be working fine.
