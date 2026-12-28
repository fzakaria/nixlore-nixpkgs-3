From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Mon, 28 Dec 2026 17:19:48 +0000
Message-ID: <608412.c8158304067@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8158304067
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, the fix works for me!

Short summary to others:
- Copy his [workaround](https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8147691759) to your `configuration.nix`
- Do a _strong_ power cycle, according to the upstream link: `systemctl poweroff # wait some seconds, turn laptop on, a reboot is not sufficient`
