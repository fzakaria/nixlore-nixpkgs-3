From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Tue, 04 Oct 2016 13:47:53 +0000
Message-ID: <19195.c251392524@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-251392524
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what it is, because we use that `clang` for everything in the Darwin `stdenv`. Would be interesting to see if Nix-on-non-NixOS-linux suffers from the same issues, and indeed whether it happens on Darwin too. I certainly wouldn't mind cutting down on our build times!
