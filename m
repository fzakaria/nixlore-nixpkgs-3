From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 17 Mar 2021 11:31:04 +0000
Message-ID: <63720.c801009348@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-801009348
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 just tried, did not change anything unfortunately. Your assumptions are correct, i am building on an x86 box. although the raspi image boots just fine on the raspi4 without `--system aarch64-linux` when i deleted those `sun4i_*` things.
