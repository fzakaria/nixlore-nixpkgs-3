From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/acme: Fix allowKeysForGroup not applying immediately"
Date: Wed, 15 Apr 2020 22:56:29 +0000
Message-ID: <85332.c614320315@nixpkgs.nixlore.dev>
In-Reply-To: <85332@nixpkgs.nixlore.dev>
References: <85332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85332#issuecomment-614320315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting sounds good to me. Is the re-addition of `SuccessExitStatus` correct? Presumably it was removed by an intervening commit?
