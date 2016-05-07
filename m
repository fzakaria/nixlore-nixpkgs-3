From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sat, 07 May 2016 01:47:03 +0000
Message-ID: <14019.c217597865@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-217597865
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the fix for this issue has been merged to staging via c99b050a.
If all goes well it should hit master in around one week or two.

In the mean time, there are 2 workaround possible by using a local [nixpkgs](https://nixos.org/nixos/manual/index.html#sec-custom-packages):
- reverting a91161a
- use #15254
