From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash: cannot create directory '/nix/store/...-bash-4.3-p42': File exist
Date: Tue, 08 Nov 2016 02:24:18 +0000
Message-ID: <10098.c259026850@nixpkgs.nixlore.dev>
In-Reply-To: <10098@nixpkgs.nixlore.dev>
References: <10098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10098#issuecomment-259026850
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still affects me on both NixOS and OSX.

I don't see how this could be solved other than changing the `mkdir` to `mkdir -p`, or temporarily moving the output that already exists.
