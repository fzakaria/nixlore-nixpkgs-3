From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: add support for gstreamer plugin
Date: Tue, 28 Apr 2020 16:30:14 +0000
Message-ID: <65835.c620716431@nixpkgs.nixlore.dev>
In-Reply-To: <65835@nixpkgs.nixlore.dev>
References: <65835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65835#issuecomment-620716431
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed only a comment about the package closure size so people needing a small closure know how to cut the size down.

I also successfully ran `nix-shell -p nix-review --run "nix-review wip"` again.
@jtojnar, @doronbehar Would you mind posting this PR [in that discourse thread](https://discourse.nixos.org/t/prs-already-reviewed/2617)?
