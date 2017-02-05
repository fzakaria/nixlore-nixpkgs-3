From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: take "name" parameter as a function argument
Date: Sun, 05 Feb 2017 20:36:00 +0000
Message-ID: <22469.c277547122@nixpkgs.nixlore.dev>
In-Reply-To: <22469@nixpkgs.nixlore.dev>
References: <22469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22469#issuecomment-277547122
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti another alternative here is just hardcoding the name to be `"src"` or something like it. I don't think the name is particularly important, since this is not the final Haskell package name anyway. This would keep the call to `callCabal2nix` straightforward.

Also, on a related note, I was about to send this a pull-request with this commit, which solves this issue and does some other things as well. What do you think? https://github.com/k0001/nixpkgs/commit/aaca094a922a1fb6e38d1cf4e054eb00fef055d4
