From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Bazel buildtools
Date: Tue, 29 May 2018 22:05:09 +0000
Message-ID: <41194.c392961555@nixpkgs.nixlore.dev>
In-Reply-To: <41194@nixpkgs.nixlore.dev>
References: <41194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41194#issuecomment-392961555
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One single derivation now. I still added separate attributes to `pkgs` for each tool so that they can be found easily with `nix-env -qa` and such.
