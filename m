From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: difference package version between nix-shell and nix-env
Date: Fri, 11 Oct 2019 19:04:45 +0000
Message-ID: <70959.c541186987@nixpkgs.nixlore.dev>
In-Reply-To: <70959@nixpkgs.nixlore.dev>
References: <70959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70959#issuecomment-541186987
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clojurians-org
I believe nix-shell ignores the path argument and always uses `<nixpkgs>` for the "-p" option.
