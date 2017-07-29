From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-frameworks: 5.34 -> 5.36
Date: Sat, 29 Jul 2017 18:01:57 +0000
Message-ID: <27531.c318847824@nixpkgs.nixlore.dev>
In-Reply-To: <27531@nixpkgs.nixlore.dev>
References: <27531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27531#issuecomment-318847824
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I applied this and #27532 and ran nix-build ./nixos/tests/plasma5.nix and it worked great. Any reason to not merge this @ttuegel?

@grahamc Did you check this with #27491 too? I am building all three together to check; I would like to merge them simultaneously so they hit the channel at once. Let me know if you have already tested all three and I will go ahead and merge.
