From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting from luks drive fails with latest kernel
Date: Mon, 30 Oct 2017 16:53:52 +0000
Message-ID: <30940.c340509683@nixpkgs.nixlore.dev>
In-Reply-To: <30940@nixpkgs.nixlore.dev>
References: <30940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30940#issuecomment-340509683
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your fast response.

I have no EFI device, so I cannot proof this, but also on another machine I get the samer error.

Are there any differences in the encryption (key size, luks version)?
Please see the [output](https://github.com/NixOS/nixpkgs/files/1428007/luksstatus.txt) of my `cryptsetup -v status lvm`.
