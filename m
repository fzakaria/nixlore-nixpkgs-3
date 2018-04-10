From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs{Stable,Unstable}: Enospec fix
Date: Tue, 10 Apr 2018 07:07:34 +0000
Message-ID: <38672.c379996923@nixpkgs.nixlore.dev>
In-Reply-To: <38672@nixpkgs.nixlore.dev>
References: <38672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38672#issuecomment-379996923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks on the bcachefs kernel, but this was probably already the case before.
