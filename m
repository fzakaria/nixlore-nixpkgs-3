From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] rstudio is broken
Date: Mon, 04 May 2020 16:59:23 +0000
Message-ID: <85921.c623583537@nixpkgs.nixlore.dev>
In-Reply-To: <85921@nixpkgs.nixlore.dev>
References: <85921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85921#issuecomment-623583537
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm... strangely `nix run nixpkgs.rstudio` doesn't work for me (it immediately returns with exit code 0), but `nix-shell -p rstudio --run "rstudio"` works fine.
