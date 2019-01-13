From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Sun, 13 Jan 2019 18:30:04 +0000
Message-ID: <53433.c453853830@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-453853830
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't report the `MonadFail` issue because it seemed like anyone who tried with LTS 13.x would immediately run into it, and I didn't want to presume what upstream's timeframe was for that update.

I didn't report the `darcs.1 ... does not exist` issue upstream because it's not clear to me what it's even complaining about (a man page, maybe??), so I didn't know if it was nix-specific or not.
