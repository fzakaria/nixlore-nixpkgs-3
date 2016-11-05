From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Sat, 05 Nov 2016 13:07:26 +0000
Message-ID: <20182.c258610356@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-258610356
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im not aware of a ui-only way to manage packages/updates on nix,
a simple/easy way to make this work for the normal channels would be to include a file/property denoting the current stable release, then nixpkgs could put it into a motd as soon as it doesn't match the current system
