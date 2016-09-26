From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Nix on OS X
Date: Mon, 26 Sep 2016 20:12:51 +0000
Message-ID: <18506.c249683499@nixpkgs.nixlore.dev>
In-Reply-To: <18506@nixpkgs.nixlore.dev>
References: <18506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-249683499
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who is completely stuck due to the age of the SDK in nixpkgs, here is a [definition](https://github.com/acowley/dotfiles/blob/master/nix/osx-sdk/10.11.nix) one can use to depend on a versioned macOS SDK. You use this in your `buildInputs` rather than the `frameworks` in nixpkgs.
