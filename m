From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duosec: fix module [20.03]
Date: Tue, 05 May 2020 22:18:57 +0000
Message-ID: <87006.c624336551@nixpkgs.nixlore.dev>
In-Reply-To: <87006@nixpkgs.nixlore.dev>
References: <87006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87006#issuecomment-624336551
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse it's an internet-facing server so I'd prefer to be safe. thanks for the heads up.

I just tested `nixos-rebuild build` with your branch and it no longer errors out. I checked `result/etc/duo/pam_duo.conf` and it has the expected content.

This looks fine. I'll see about cherry-picking the module now. Thanks!
