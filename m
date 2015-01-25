From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 19:19:35 +0000
Message-ID: <5949.c71387137@nixpkgs.nixlore.dev>
In-Reply-To: <5949@nixpkgs.nixlore.dev>
References: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71387137
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about cross-compilation in nix (that should probably change) but is it regularly tested as part of hydra builds? if not, it probably should be, to prevent things like this from happening again.
