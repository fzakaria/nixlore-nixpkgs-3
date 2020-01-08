From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multibootusb does not run
Date: Wed, 08 Jan 2020 14:27:22 +0000
Message-ID: <76844.c572078766@nixpkgs.nixlore.dev>
In-Reply-To: <76844@nixpkgs.nixlore.dev>
References: <76844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76844#issuecomment-572078766
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With recent updates it works again:

```
$ sudo multibootusb
[sudo] password for romildo: 
Using python version  3.6.10 (default, Dec 18 2019, 19:48:10) 
[GCC 9.2.0] on platform Linux-5.4.8-x86_64-with-glibc2.3.4
Running multibootusb version 9.2.0 from installed system...
Starting multibootusb GUI...
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-root'
Cleaning old multibootusb directory...
Syslinux exist in multibootusb directory...
Using pyudev for detecting USB drives...
No USB device found...
```
