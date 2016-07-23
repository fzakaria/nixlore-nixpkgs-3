From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix nixos-version --hash when building from git
Date: Sat, 23 Jul 2016 22:01:49 +0000
Message-ID: <17218.c234742965@nixpkgs.nixlore.dev>
In-Reply-To: <17218@nixpkgs.nixlore.dev>
References: <17218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17218#issuecomment-234742965
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please use the long hash for `--version`? I’m a bit worried that nixpkgs could have collisions in the future due to the sheer amount of commits.
