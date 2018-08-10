From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang++ works in nix-shell, but doesn't when installed into the user profile
Date: Fri, 10 Aug 2018 14:58:57 +0000
Message-ID: <44860.c412108834@nixpkgs.nixlore.dev>
In-Reply-To: <44860@nixpkgs.nixlore.dev>
References: <44860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44860#issuecomment-412108834
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No stdenv should include C++. This is definitely a bug, but one that I hope is fixed in #44221.
