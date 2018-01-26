From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recursive nix?
Date: Fri, 26 Jan 2018 11:42:50 +0000
Message-ID: <34284.c360764245@nixpkgs.nixlore.dev>
In-Reply-To: <34284@nixpkgs.nixlore.dev>
References: <34284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34284#issuecomment-360764245
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think specifically for this case (you do not build, you just evaluate) you can override `NIX_STATE_DIR`  and maybe something else like that (read about environment variables in `man nix-env`)…
