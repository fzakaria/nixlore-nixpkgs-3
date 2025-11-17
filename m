From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valid profile names for nixos-rebuild?
Date: Mon, 17 Nov 2025 13:07:08 +0000
Message-ID: <9800.c3541745377@nixpkgs.nixlore.dev>
In-Reply-To: <9800@nixpkgs.nixlore.dev>
References: <9800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9800#issuecomment-3541745377
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nixos-rebuild-ng` and `systemd-boot` this definitely works.

![Image](https://github.com/user-attachments/assets/35a5df3f-83f5-467b-afe7-f1c1af5cace2)

So I am assuming either the bug was fixed or it is an bug in GRUB only. If that is the case I think we need to open a bug for whatever the GRUB code is doing. But not a `nixos-rebuild` bug.
