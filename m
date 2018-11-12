From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_custom should accept a list of kernel patches
Date: Mon, 12 Nov 2018 19:44:31 +0000
Message-ID: <50241.c438005440@nixpkgs.nixlore.dev>
In-Reply-To: <50241@nixpkgs.nixlore.dev>
References: <50241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50241#issuecomment-438005440
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tathougies it's a hint to the evaluator for what to do about attributes that evaluate to sets (to recurse or not), see e.g., https://github.com/NixOS/nix/blob/master/src/libexpr/get-drvs.cc#L350
