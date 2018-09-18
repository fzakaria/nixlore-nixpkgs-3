From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Tue, 18 Sep 2018 09:51:01 +0000
Message-ID: <46527.c422329954@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-422329954
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I can do that, raising the question "shouldn't it be allowed to be bigger?".

Regardless of what it *looks* like, it is evidently too big for the vmware-vmsvc code to handle as it is now :/

I'm thinking of patching the vmware service in the Nix derivation, but it would of course be better to have it done upstream or that Nix generated a smaller file.
