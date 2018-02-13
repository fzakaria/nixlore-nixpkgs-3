From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: enable parallel building; allow embed script
Date: Tue, 13 Feb 2018 15:15:35 +0000
Message-ID: <34935.c365296881@nixpkgs.nixlore.dev>
In-Reply-To: <34935@nixpkgs.nixlore.dev>
References: <34935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34935#issuecomment-365296881
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an iPXE script which is embedded into the iPXE binary. This is useful for chainloading iPXE from stock PXE firmware without ending up in a boot loop.
