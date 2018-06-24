From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: can't detect default hypervisor nor setting one
Date: Sun, 24 Jun 2018 10:49:32 +0000
Message-ID: <42433.c399747352@nixpkgs.nixlore.dev>
In-Reply-To: <42433@nixpkgs.nixlore.dev>
References: <42433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42433#issuecomment-399747352
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @volth! WIth `dconf`, `virt-manager` now remember the last connection and don't display the warning message at startup anymore.
