From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail: cannot switch euid/egid to root
Date: Thu, 22 Dec 2016 14:17:35 +0000
Message-ID: <21356.c268808221@nixpkgs.nixlore.dev>
In-Reply-To: <21356@nixpkgs.nixlore.dev>
References: <21356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21356#issuecomment-268808221
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix model means that everyone can write (not just take from the central repository) and install a package without breaking anything; so a package cannot make anything setuid on its own.

Security policies are global, so they are managed on the NixOS side.
