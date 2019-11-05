From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 05 Nov 2019 21:11:01 +0000
Message-ID: <72401.c550021544@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-550021544
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `findiso=` is similar to the [`root=`](https://www.freedesktop.org/software/systemd/man/systemd-fstab-generator.html#root=) kernel parameter, is it not? What is differnet about `findiso=` compared to it? 

`copytoram` is to be handled by the [`systemd.volatile=`](https://www.freedesktop.org/software/systemd/man/systemd-fstab-generator.html#systemd.volatile=) parameter
