From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.tcltls doesn't seem to work / add tcl.withPackages
Date: Wed, 04 Apr 2018 11:34:26 +0000
Message-ID: <38406.c378569391@nixpkgs.nixlore.dev>
In-Reply-To: <38406@nixpkgs.nixlore.dev>
References: <38406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38406#issuecomment-378569391
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be possible to create a tcl build hook for that, at the moment this seems to be set manually:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/fossil/default.nix#L26
