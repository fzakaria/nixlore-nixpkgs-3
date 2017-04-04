From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 04 Apr 2017 19:26:56 +0000
Message-ID: <24556.c291606314@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291606314
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden Right, so Arch is not setting the host id, as I suspected.

Did you reboot after running `mkinitcpio -p linux` in Arch?

If you did, my suggestion is for you to try setting the `spl.spl_hostid` parameter in your boot loader configuration, following the instructions I mentioned above...
