From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Tue, 05 Dec 2017 14:15:52 +0000
Message-ID: <27688.c349316404@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-349316404
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please look at #11529. It did that and more years ago. SLNOS now
> maintains those patches, so I can cherry-pick them from SLNOS master to
> the current master if you're interested.

Okay. I pushed the SLNOS version to #11529 anyway. It has the workaround
for the submodule warnings bug (see
https://github.com/NixOS/nixpkgs/pull/11529/commits/df8987375eec5b20c6cdd09e27d8f7865b553b3b#diff-8dda4a0b1d45133da80186d3ce78f966R170
and `warnings` at the bottom of the same file).
