From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impurity causing initrd failing to build (due to filesystem/ext4)
Date: Mon, 23 May 2016 12:16:32 +0000
Message-ID: <15581.c220964000@nixpkgs.nixlore.dev>
In-Reply-To: <15581@nixpkgs.nixlore.dev>
References: <15581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15581#issuecomment-220964000
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out the issue was completely different impurity: https://github.com/snabblab/snabblab-nixos/issues/42#issuecomment-220933393

I'll open a trivial PR soon to address this (testing now if it works)
