From: "alehander92" <alehander92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup can't find crate "std"
Date: Wed, 28 Feb 2024 16:09:45 +0000
Message-ID: <25863.c1969320000@nixpkgs.nixlore.dev>
In-Reply-To: <25863@nixpkgs.nixlore.dev>
References: <25863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25863#issuecomment-1969320000
X-GitHub-Login: alehander92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i know this is resolved, just if someone has a similar error these days for info: i had this problem when copying the `rustc` binary/link from my nix setup instead of linking to it: linking to it resolved it
