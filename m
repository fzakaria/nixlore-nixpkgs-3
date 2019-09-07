From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate does not handle renames
Date: Sat, 07 Sep 2019 09:16:36 +0000
Message-ID: <68249.c529089943@nixpkgs.nixlore.dev>
In-Reply-To: <68249@nixpkgs.nixlore.dev>
References: <68249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68249#issuecomment-529089943
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i created the issues with carnix and crate2nix and have since also created a little test project: https://github.com/gilligan/rs-nix-test

I guess i might be able to fix/add support for this in crate2nix but I prefer to not touch the carnix code base and haven't received any feedback from the author despite multiple attempts on different channels.
