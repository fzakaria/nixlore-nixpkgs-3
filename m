From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc/resolv.conf` generation broken in systemd containers
Date: Fri, 19 Oct 2018 16:23:08 +0000
Message-ID: <15164.c431419492@nixpkgs.nixlore.dev>
In-Reply-To: <15164@nixpkgs.nixlore.dev>
References: <15164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15164#issuecomment-431419492
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that is the file copied from the host. It can't reach it since it's not on the same network.
