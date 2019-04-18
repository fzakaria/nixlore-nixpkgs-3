From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Thu, 18 Apr 2019 05:29:16 +0000
Message-ID: <59742.c484361323@nixpkgs.nixlore.dev>
In-Reply-To: <59742@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#issuecomment-484361323
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please let me know what should I fix there.

I still think systemd unit needs to be disabled. But it seems this is not trivial and requires some hacking in nixos/modules/system/boot/systemd.nix (which I already did and will PR soon).
