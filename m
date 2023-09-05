From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Tue, 05 Sep 2023 02:59:03 +0000
Message-ID: <26722.c1705879495@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1705879495
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > after adding `boot.kernelParams = [ "quiet" "udev.log_level=3" ];` there is no more messages in text mode
> 
> Is this actually what other distros do?

[Yes.](https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/blob/main/grub.default?ref_type=heads#L6)
