From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.15 -> 1.17
Date: Fri, 10 Aug 2018 15:35:52 +0000
Message-ID: <44296.c412120338@nixpkgs.nixlore.dev>
In-Reply-To: <44296@nixpkgs.nixlore.dev>
References: <44296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44296#issuecomment-412120338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[That's probably the problem](https://hydra.nixos.org/build/79274638/nixlog/1/raw) on darwin:
> error: non-void function 'gdbm_sync' should return a value
