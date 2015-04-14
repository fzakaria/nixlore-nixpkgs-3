From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmd update to 2.067.0
Date: Tue, 14 Apr 2015 16:15:42 +0000
Message-ID: <7256.c92943252@nixpkgs.nixlore.dev>
In-Reply-To: <7256@nixpkgs.nixlore.dev>
References: <7256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7256#issuecomment-92943252
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks -- when I try nix-build or nix-shell in nixpkgs/ I get failures like 
`error: assertion failed at "/home/charles/nixpkgs/pkgs/top-level/all-packages.nix":4899:15`

I assume there is something different about the travis build environment which I am not getting.

Eventually I did find nox-review but was somewhat frustrated since I was only able to review uncommitted changes or pull requests (but not my local branch)
