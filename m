From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: 17.4.1.054.0712 -> 18.2.0.183.1748
Date: Sat, 18 Aug 2018 16:31:56 +0000
Message-ID: <44624.c414070135@nixpkgs.nixlore.dev>
In-Reply-To: <44624@nixpkgs.nixlore.dev>
References: <44624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44624#issuecomment-414070135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Na, no need - I can imagine there's usecases where people might need to use the 18.x version too, even having to manually download yet another binary is not that appealing.

I'd like to keep sqldeveloper usable for Darwin users, and given we don't support oraclejdk on that platform in nixpkgs, I'm not very keen on making 18.2 default for now, but keep it as a separate derivation.

I rebased your commit, splitted it separate `18.2.nix` file, exposed it in top-level as `sqldeveloper_18`, and added myself and you as maintainers ;-)
You can find the changes at https://github.com/flokli/nixpkgs/tree/sqldeveloper-18.2 . Let me know if this works for you :-)
