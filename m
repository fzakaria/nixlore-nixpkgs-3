From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Mon, 12 Feb 2018 00:17:43 +0000
Message-ID: <20649.c364804513@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-364804513
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting LD_LIBRARY_PATH works

Thanks for the answer. Even if I set LD_LIBRARY_PATH and delete a line `@osx Homebrew` in `REQUIRE`, `Pkg.resolve()` starts installing Homebrew.jl. Any suggestion?
