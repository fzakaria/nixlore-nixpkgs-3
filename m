From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 05 Nov 2019 19:53:50 +0000
Message-ID: <72401.c549991768@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-549991768
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am not really familiar with how the live cd works, I plan to look into it slightly later. But as I mentioned in my first comment, systemd natively knows how to assemble a stateless system from the underlying root mountpoint and overlayfs (which can be in RAM) on top of it – I haven’t looked into the livecd stuff, so I don’t know, but isn’t it better than copytoram?

I have no idea what findiso is, but if it is something about discovering the rootfs, then I don’t think systemd does anything like that.
