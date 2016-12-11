From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Sun, 11 Dec 2016 18:07:14 +0000
Message-ID: <21029.c266297098@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-266297098
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think options are better for this eg. [development/interpreters/erlang/R18.nix](https://github.com/NixOS/nixpkgs/blob/6b964d953a5dd46d5f97b4612939af3bc53028d0/pkgs/development/interpreters/erlang/R18.nix#L6)
Using null values for packages can result in confusing errors when trying to use them in paths for example and it's easier to disable an option by default.
