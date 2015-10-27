From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: added darwin frameworks for stack and halive
Date: Tue, 27 Oct 2015 20:19:23 +0000
Message-ID: <10605.c151631103@nixpkgs.nixlore.dev>
In-Reply-To: <10605@nixpkgs.nixlore.dev>
References: <10605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10605#issuecomment-151631103
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/10653 is probably related to this change. @pikajude, do you by any chance know what causes some Haskell packages to depend on `Cocoa` even though their Cabal file doesn't mention that library anywhere, i.e. `stack`?
