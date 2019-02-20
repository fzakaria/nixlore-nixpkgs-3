From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktouch: init at 18.12.0
Date: Wed, 20 Feb 2019 19:23:58 +0000
Message-ID: <53859.c465718797@nixpkgs.nixlore.dev>
In-Reply-To: <53859@nixpkgs.nixlore.dev>
References: <53859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53859#issuecomment-465718797
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra this package _never_ built successfully on master: https://hydra.nixos.org/job/nixpkgs/trunk/ktouch.x86_64-linux/all  Now reported as https://github.com/NixOS/nixpkgs/issues/56097

However, [on 18.09 it does build](https://hydra.nixos.org/job/nixos/release-18.09/nixpkgs.ktouch.x86_64-linux/all).
