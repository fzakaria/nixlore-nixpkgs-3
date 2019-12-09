From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Mon, 09 Dec 2019 07:10:38 +0000
Message-ID: <72401.c563096127@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-563096127
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it turns out that NixOS' current initrd already is an initramfs and everyone is using the wrong terminology?!

Yes.

Even the NixOS options say 'initrd' and not 'initramfs' (e.g. `boot.initrd.availableKernelModules`).
