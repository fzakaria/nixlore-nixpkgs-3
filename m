From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Tue, 20 Oct 2020 23:03:55 +0000
Message-ID: <35536.c713188720@nixpkgs.nixlore.dev>
In-Reply-To: <35536@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#issuecomment-713188720
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now resolved all the merge conflicts and removed the commit that was no longer relevant since the functionality had since been implemented in another PR.

I have also done as @wmertens sugested and implemented support for Sieve scripts being either a string with the script or a path and the module will automatically detect the string script and write it to the store.

@uwap I hope this addresses the reservations you had.
