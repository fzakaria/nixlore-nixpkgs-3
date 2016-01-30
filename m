From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afew: 3f1e5e9 -> 9744c18
Date: Sat, 30 Jan 2016 14:54:31 +0000
Message-ID: <12677.c177198946@nixpkgs.nixlore.dev>
In-Reply-To: <12677@nixpkgs.nixlore.dev>
References: <12677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12677#issuecomment-177198946
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes more sense to use a package name with git and timestamp here to fix upgrading with `nix-env`, like `afew-git-2015-01-30` because there doesn't seem to be any releases.
