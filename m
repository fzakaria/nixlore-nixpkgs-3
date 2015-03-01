From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: scim
Date: Sun, 01 Mar 2015 14:02:14 +0000
Message-ID: <6615.c76597919@nixpkgs.nixlore.dev>
In-Reply-To: <6615@nixpkgs.nixlore.dev>
References: <6615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6615#issuecomment-76597919
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package updated. I can squash the update-version commit in the first one, if you want me to!

Note: The first commit, which does not build on travis, builds on my machine (`nix-env -iA pkgs.scim -f .` from the nixpkgs root directory). Tell me how to do chroot builds if you want me to test this, too!
