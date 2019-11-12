From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.fetchTarball is broken
Date: Tue, 12 Nov 2019 11:56:10 +0000
Message-ID: <73274.c552862989@nixpkgs.nixlore.dev>
In-Reply-To: <73274@nixpkgs.nixlore.dev>
References: <73274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73274#issuecomment-552862989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping the executables wouldn't be nice, I think.  Patching the nix sources in nixpkgs to use absolute paths for these... probably not nice either.
