From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-repl: Remove"
Date: Wed, 15 Aug 2018 14:59:43 +0000
Message-ID: <44903.c413225133@nixpkgs.nixlore.dev>
In-Reply-To: <44903@nixpkgs.nixlore.dev>
References: <44903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44903#issuecomment-413225133
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can replace the `nix-repl` binary with a script that just warns about the deprecation and then runs `nix repl`.
