From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/hoogle.nix: make an empty packages list possible
Date: Mon, 21 Nov 2016 20:32:12 +0000
Message-ID: <20619.c262058439@nixpkgs.nixlore.dev>
In-Reply-To: <20619@nixpkgs.nixlore.dev>
References: <20619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20619#issuecomment-262058439
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not fond of the warning. If we consider `[]` a valid input, then the expression should just work -- no warnings, nothing. If we consider `[]` an invalid input, then the expression should throw an error at the time of evaluation.
