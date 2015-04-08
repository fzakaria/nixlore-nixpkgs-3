From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Staging] Binutils 2.23.1 -> 2.25 breaks ld
Date: Wed, 08 Apr 2015 19:04:30 +0000
Message-ID: <7274.c91005908@nixpkgs.nixlore.dev>
In-Reply-To: <7274@nixpkgs.nixlore.dev>
References: <7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7274#issuecomment-91005908
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should revert the `binutils` update from `staging` until that issue has been fixed. `staging` is supposed to be used for tested code only so that we can merge it at any time we want to. With the `binutils` update in place, we cannot do that.
