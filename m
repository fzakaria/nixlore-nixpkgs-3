From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: include date in standard output
Date: Sat, 02 Jul 2016 20:06:08 +0000
Message-ID: <16663.c230119594@nixpkgs.nixlore.dev>
In-Reply-To: <16663@nixpkgs.nixlore.dev>
References: <16663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16663#issuecomment-230119594
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, @zimbatm, I updated this pull request.  I am using `pushd` and `popd` so that whole block of commands that fetches git information will be run in the correct directory.  I think this is nicer than using `-C "$dir"` because there will be less repetition, but I don't feel too strongly about it.
