From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell can't be run
Date: Tue, 11 Feb 2020 21:08:20 +0000
Message-ID: <79800.c584852823@nixpkgs.nixlore.dev>
In-Reply-To: <79800@nixpkgs.nixlore.dev>
References: <79800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79800#issuecomment-584852823
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a work-around you could start bash and then `nix-shell`, and for convenience create a wrapper script that execs.
