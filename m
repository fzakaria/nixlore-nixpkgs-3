From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Sat, 17 Oct 2020 19:25:14 +0000
Message-ID: <84816.c711068268@nixpkgs.nixlore.dev>
In-Reply-To: <84816@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#issuecomment-711068268
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot that `nix-build`, `nix-env` and `nix-shell` all work slightly different and that resulted in me overriding the shell incorrectly. :facepalm: 

With your fix it now also works in a pure `nix-shell` (i.e. without impure access to my systems qtwayland). Thank you for all your input.
