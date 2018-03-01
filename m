From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Thu, 01 Mar 2018 09:33:23 +0000
Message-ID: <35622.c369533329@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-369533329
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat unless you know how to prevent qemu from playing a rogue dhcp server (by parameters),
I don't know how to solve this. The revert maybe should also add a reference to the failing test.
Otherwise the next person will do the same mistake and upgrade dhcpcd.
