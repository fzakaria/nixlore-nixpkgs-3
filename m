From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update oraclejdk8 package to use patch 40 (latest)
Date: Sun, 15 Mar 2015 20:30:04 +0000
Message-ID: <6778.c81227039@nixpkgs.nixlore.dev>
In-Reply-To: <6778@nixpkgs.nixlore.dev>
References: <6778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6778#issuecomment-81227039
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti is correct. Use `nix-hash` to convert between base16 and base32 and you'll see they're the same. If the hashes were wrong, this PR will not fix them.
