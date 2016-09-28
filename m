From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Wed, 28 Sep 2016 17:05:00 +0000
Message-ID: <17988.c250230904@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-250230904
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, it was busybox after all. I've attached the coredump that I get when manually running `busybox tar` using the one in https://github.com/dezgeg/nixpkgs/commit/30a8a494ddfd489bbaba9f24e2040e096a47bd1f .

[core.base64.txt](https://github.com/NixOS/nixpkgs/files/498801/core.base64.txt)
