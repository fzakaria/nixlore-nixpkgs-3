From: "namore" <namore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Fri, 29 Apr 2016 13:23:28 +0000
Message-ID: <10026.c215709677@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-215709677
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel It appears both pkgs.nix and fixedHashes.nix require an update. The first file contains md5 hashes and the latter sha1 hashes.

I identified at least 2260 hashes that need updating to install texlive-full. Since I already changed them, should I open a pull request with the updated hashes?
