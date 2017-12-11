From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Mon, 11 Dec 2017 09:46:08 +0000
Message-ID: <32556.c350672907@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-350672907
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, not great. With latest nixos-unstable
On boot: grub -> few stage 1 messages -> Plymouth splash -> few stage 1 messages for a moment -> tty login prompt for a moment -> display manager
[ on some hardware only - On reboot: blinking cursor for some time -> Plymouth splash for a moment ]
