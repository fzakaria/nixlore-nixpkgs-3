From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imake: only use tradcpp on Darwin
Date: Wed, 05 Dec 2018 18:27:27 +0000
Message-ID: <51578.c444590988@nixpkgs.nixlore.dev>
In-Reply-To: <51578@nixpkgs.nixlore.dev>
References: <51578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51578#issuecomment-444590988
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xorg-cf-files-1.0.6 should have support for aarch64: https://bugs.launchpad.net/linaro-aarch64/+bug/1137510

Could it be that `tradcpp` fails to define `__aarch64__`?
