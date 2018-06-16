From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskell.lib.justStaticExecutables` doesn't seem to reduce closure size
Date: Sat, 16 Jun 2018 11:12:08 +0000
Message-ID: <42095.c397805215@nixpkgs.nixlore.dev>
In-Reply-To: <42095@nixpkgs.nixlore.dev>
References: <42095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42095#issuecomment-397805215
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this with `scotty` and `hakyll` and in that case it does seem to reduce the closure size. Maybe this is something `pandoc` specific?
