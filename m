From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Fri, 29 Apr 2016 14:41:11 +0000
Message-ID: <14778.c215739843@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-215739843
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, [this is what happens](https://github.com/NixOS/nixpkgs/issues/15083#issue-151877900) if using systemd to mount /tmp as tmpfs in [this way](https://github.com/NotaseCretagen/nixosian/blob/9cca80c018958c0c6392837e89ac72f97f263d76/configuration.nix#L809-L828)
