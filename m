From: "Minoru" <Minoru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsboat broken in single-user mode
Date: Sun, 22 Dec 2019 15:32:04 +0000
Message-ID: <60845.c568272891@nixpkgs.nixlore.dev>
In-Reply-To: <60845@nixpkgs.nixlore.dev>
References: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845#issuecomment-568272891
X-GitHub-Login: Minoru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, note that Newsboat's tarballs are packed with [pixz](https://github.com/vasi/pixz), which is an *indexed* compressor. It seems compatible with original `xz`—I just checked, and xz 5.2.4 decompressed pixz 1.0.6 output just fine—but perhaps some versions are indeed incompatible?

This won't explain sporadic failures, though.
