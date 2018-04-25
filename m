From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p gcc` no longer works if `argv[0]` is not equal to `nix-shell`
Date: Wed, 25 Apr 2018 18:30:02 +0000
Message-ID: <39307.c384388633@nixpkgs.nixlore.dev>
In-Reply-To: <39307@nixpkgs.nixlore.dev>
References: <39307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39307#issuecomment-384388633
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think this is a bug in Nix: https://github.com/NixOS/nix/blob/master/src/nix-build/nix-build.cc#L92

Not sure how to fix it though.
