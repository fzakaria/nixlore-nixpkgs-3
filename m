From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isDir in pkgs/top-level/impure.nix always succeeds if path exists
Date: Fri, 01 Sep 2023 13:25:48 +0000
Message-ID: <37332.c1702747089@nixpkgs.nixlore.dev>
In-Reply-To: <37332@nixpkgs.nixlore.dev>
References: <37332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37332#issuecomment-1702747089
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear to me whether this has been fixed and regressed again since 2018, but the most recent form of this I've seen was caused by https://github.com/NixOS/nix/issues/8838 (just fixed).
