From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation about single-user mode and read-only /nix/store
Date: Thu, 08 Sep 2016 05:08:23 +0000
Message-ID: <2126.c245495028@nixpkgs.nixlore.dev>
In-Reply-To: <2126@nixpkgs.nixlore.dev>
References: <2126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2126#issuecomment-245495028
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the multi-user documentation: https://github.com/NixOS/nix/blob/312bab008d835dd9c8939b803d2bc7af4f82a811/doc/manual/installation/multi-user.xml
and here's the single-user documentation: https://github.com/NixOS/nix/blob/312bab008d835dd9c8939b803d2bc7af4f82a811/doc/manual/installation/single-user.xml

The single-user documentation still contains this phrase, which I believe is an example of the problem:

> In single-user mode, all Nix operations that access the database in prefix/var/nix/db or modify the Nix store in prefix/store must be performed under the user ID that owns those directories. This is typically root. (If you install from RPM packages, that’s in fact the default ownership.) However, on single-user machines, it is often convenient to chown those directories to your normal user account so that you don’t have to su to root all the time.
