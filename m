From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn does not work with debootstrap created systems
Date: Wed, 31 Jan 2024 13:14:44 +0000
Message-ID: <20116.c1919082449@nixpkgs.nixlore.dev>
In-Reply-To: <20116@nixpkgs.nixlore.dev>
References: <20116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20116#issuecomment-1919082449
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update January 2024: Still present, still works.

But I'm wondering where this issue is most appropriately fixed. Perhaps in systemd's core/main.c?
