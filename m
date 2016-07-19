From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Tue, 19 Jul 2016 05:18:04 +0000
Message-ID: <10492.c233534668@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-233534668
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it can be a part of the standard `docker.nix` purely because its a `ZFS` thing and there are multiple ways to do `ZFS` at the moment which may or may not involve a mount point for /var/lib/docker AFAIK.

Would be nice though, I am finding that I am increasingly needing to add an `After` parameter for `ZFS` mounts and I haven't even been using ZFS+NixOS as my daily driver for quite some time.
