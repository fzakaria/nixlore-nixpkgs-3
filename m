From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [callCabal2nix] copyFile: does not exist (No such file or directory) due to symlink file.
Date: Mon, 02 Jul 2018 08:57:14 +0000
Message-ID: <42550.c401721097@nixpkgs.nixlore.dev>
In-Reply-To: <42550@nixpkgs.nixlore.dev>
References: <42550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42550#issuecomment-401721097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rizary could you try #42658 to call cabal2nix with `--subpath hspec-core` and see if it resolves your problem?
