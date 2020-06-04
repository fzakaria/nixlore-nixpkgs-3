From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to use qboot
Date: Thu, 04 Jun 2020 11:45:52 +0000
Message-ID: <88574.c638797547@nixpkgs.nixlore.dev>
In-Reply-To: <88574@nixpkgs.nixlore.dev>
References: <88574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88574#issuecomment-638797547
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed an embarrassing type-system mistake (I forgot to allow null, despite that being the default...)

@ofborg test simple qboot
