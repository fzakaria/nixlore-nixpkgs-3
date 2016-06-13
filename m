From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inline-c-cpp fails to build on OS X (missing stdc++)
Date: Mon, 13 Jun 2016 21:17:34 +0000
Message-ID: <16213.c225711507@nixpkgs.nixlore.dev>
In-Reply-To: <16213@nixpkgs.nixlore.dev>
References: <16213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16213#issuecomment-225711507
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal2nix` drops dependencies on `stdc++` because I'm not sure which package should be linked to fulfill them. Normally, the compiler provides that library, but apparently that's different on Darwin?
