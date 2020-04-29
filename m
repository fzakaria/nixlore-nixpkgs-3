From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Wed, 29 Apr 2020 14:26:49 +0000
Message-ID: <85875.c621246528@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-621246528
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass `-I nixpkgs=/path/to/your/nixpkgs` to nixos-rebuild.
