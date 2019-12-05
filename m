From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.8.5.0
Date: Thu, 05 Dec 2019 00:01:07 +0000
Message-ID: <64704.c561901541@nixpkgs.nixlore.dev>
In-Reply-To: <64704@nixpkgs.nixlore.dev>
References: <64704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64704#issuecomment-561901541
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged spago in https://github.com/NixOS/nixpkgs/pull/74557.

However, this builds it from source and doesn't use the easy-purescript-nix approach.

If spago built from source breaks frequently, it might make sense to go back and use the easy-purescript-nix approach.
