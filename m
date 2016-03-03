From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 22:49:49 +0000
Message-ID: <13622.c192004009@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-192004009
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there is already a `scala_2_11` name, but the file is the `default.nix` file. I think it's safe to say that the `default.nix` file can change to `2.11.nix` (especially with the pending release of 2.12) and we already have the ease of just installing `pkgs.scala` for whatever the most recent version of Scala is (major or minor).

If we have agreement on that I can push up a new commit with `default.nix -> 2.11.nix`.
