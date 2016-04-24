From: "m-a-t" <m-a-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsof-4.87 fails on Mac OS X 10.9
Date: Sun, 24 Apr 2016 20:16:00 +0000
Message-ID: <4778.c214030571@nixpkgs.nixlore.dev>
In-Reply-To: <4778@nixpkgs.nixlore.dev>
References: <4778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4778#issuecomment-214030571
X-GitHub-Login: m-a-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my fresh nix installation on Mac OS 10.11, "nix-env -i lsof" still fails (see [output.txt](https://github.com/NixOS/nixpkgs/files/233637/output.txt)). By now, I assume the pure stdenv is used, so XCode shouldn't make a difference anymore.

git-annex seems to be no more available, but this is another issue.
