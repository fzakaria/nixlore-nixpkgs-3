From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Sun, 03 May 2020 06:49:11 +0000
Message-ID: <86496.c623063863@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-623063863
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout While browsing your links, I've discovered that it is possible to set RTS options using `GHCRTS` environment variable. I've tried limiting number of threads used and cachix doesn't crash anymore. I run into some more problems, so can't confirm that it works yet.
