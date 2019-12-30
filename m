From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Mon, 30 Dec 2019 15:48:32 +0000
Message-ID: <76690.c569715174@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-569715174
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending code is here: 

https://github.com/NixOS/nixpkgs/blob/release-19.09/nixos/modules/system/boot/loader/grub/install-grub.pl#L518-L522

I don't see why it wouldn't run.
