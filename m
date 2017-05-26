From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup can't find crate "std"
Date: Fri, 26 May 2017 21:24:36 +0000
Message-ID: <25863.c304391393@nixpkgs.nixlore.dev>
In-Reply-To: <25863@nixpkgs.nixlore.dev>
References: <25863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25863#issuecomment-304391393
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For rust and Nixos I would propose to use the rust-overlay https://github.com/mozilla/nixpkgs-mozilla
Then you don't have to play any environment variable tricks :)
