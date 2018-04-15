From: "andreivolt" <andreivolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init at 1.8
Date: Sun, 15 Apr 2018 20:28:23 +0000
Message-ID: <38619.c381435492@nixpkgs.nixlore.dev>
In-Reply-To: <38619@nixpkgs.nixlore.dev>
References: <38619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38619#issuecomment-381435492
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @hlolli, I've tried running @jgertm's derivation alongside node 9.2 with the same result (`lumo: symbol lookup error: lumo: undefined symbol:`).

It seems it would probably be easier to find a fix for this issue instead of building from source, as that would require quite a bit of fiddling with the build script.
