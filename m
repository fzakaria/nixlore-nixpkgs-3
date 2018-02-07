From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-shell from a user account
Date: Wed, 07 Feb 2018 16:42:30 +0000
Message-ID: <5712.c363830667@nixpkgs.nixlore.dev>
In-Reply-To: <5712@nixpkgs.nixlore.dev>
References: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712#issuecomment-363830667
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhairavah Maybe your `TMPDIR` for user points into `/run/user/0/` which is only accessible by root?
