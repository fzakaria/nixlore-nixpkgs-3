From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Sun, 20 Mar 2016 19:46:45 +0000
Message-ID: <14000.c199004124@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199004124
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Mission Complete

Waiting for reviews now.
Please try to address this as soon as possible to avoid letting these patches bit-rots.

As noted before, please review one patch at a time to follow the logic of the rewrites, otherwise, this changes might be harder to digest.

These changes are going a bit further than what is done in #9400, as these changes are also using the extend functions for replacing the `pkgsFun` content.  In addition, I also included the separation of the logic of `all-packages.nix` (#10307) and moved it into `top-level/default.nix`.  This makes this refactoring nicer.
