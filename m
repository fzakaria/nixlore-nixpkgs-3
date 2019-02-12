From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 22:27:49 +0000
Message-ID: <17126.c462962570@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462962570
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are a lot of ways of resolving this problem that do not involve changing the default. For example, allowUnfree = false  could be explicitly included in the default configuration.nix file. Also, the system allowUnfree setting could propagate rather than each user needing to opt in as well. Right now this is particularly confusing on single user systems which I imagine is a common use case.
