From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppArmor fails to load with kernel 5.1.0
Date: Tue, 13 Aug 2019 00:46:16 +0000
Message-ID: <61145.c520646519@nixpkgs.nixlore.dev>
In-Reply-To: <61145@nixpkgs.nixlore.dev>
References: <61145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61145#issuecomment-520646519
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, this seems to be fixed by a reboot. Is there some way to say "reboot required" from `nixos-rebuild switch`?
