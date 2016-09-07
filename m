From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 18:24:59 +0000
Message-ID: <18386.c245372749@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245372749
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: No I don't, but I'll try to look.  Maybe I'll try to figure out how to build `pkgs/top-level/release-cross.nix` and see if that works in the current master.  I do know that my attempts to cross-build all failed with various errors before I made the changes in this pull request, which allowed me to finally build "hello" for the Raspberry Pi.
