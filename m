From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: khal
Date: Sun, 01 Mar 2015 12:41:28 +0000
Message-ID: <6313.c76595073@nixpkgs.nixlore.dev>
In-Reply-To: <6313@nixpkgs.nixlore.dev>
References: <6313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6313#issuecomment-76595073
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the package to 0.4.0, which removes the "docopt" dependency.

Just a quick question besides: I tested the installation via `nix-env -iA pkgs.khal -f .` from the nixpkgs root directory, but surprisingly I cannot remove the package afterwards (neither `nix-env -e khal` nor `nix-env -e khal -f .` work) - How to do this?
