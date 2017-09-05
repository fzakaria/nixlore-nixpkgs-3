From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building GHC with nix-shell errors on macOS 10.12
Date: Tue, 05 Sep 2017 15:45:19 +0000
Message-ID: <28997.c327217456@nixpkgs.nixlore.dev>
In-Reply-To: <28997@nixpkgs.nixlore.dev>
References: <28997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28997#issuecomment-327217456
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is this behavior considered a bug? (e.g. nix-shell should be able to build any given package?) By the way, `--pure` fails the configure step due to missing git -- I assume that's due to differences building in a git repository vs getting the `.tar.gz` sources. I assume that's *not* a bug because nix doesn't guarantee building works in the source control repository checkout.
