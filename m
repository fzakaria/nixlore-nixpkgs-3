From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: impossible to add hooks
Date: Sat, 14 Aug 2021 19:29:26 +0000
Message-ID: <51152.c898949237@nixpkgs.nixlore.dev>
In-Reply-To: <51152@nixpkgs.nixlore.dev>
References: <51152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51152#issuecomment-898949237
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this issue, while trying to do VFIO single GPU passthrough. Issue is not stale.

The [documentation](https://nixos.org/manual/nix/stable/#ch-files) states that `sysconfdir` is `/etc`, so the path is incorrect in this case.
