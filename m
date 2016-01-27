From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: support force-creating all directories and symlinking only files
Date: Wed, 27 Jan 2016 10:12:38 +0000
Message-ID: <4621.c175527005@nixpkgs.nixlore.dev>
In-Reply-To: <4621@nixpkgs.nixlore.dev>
References: <4621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4621#issuecomment-175527005
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dealing with https://github.com/NixOS/nix/issues/341 will (probably) include implementing `buildEnv` in C++. After that I assume nixpkgs will just directly use `buildEnv` from nix. (For now it isn't really important how exactly.)

Hopefully the issue won't be stranded for too long anymore.
