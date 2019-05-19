From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sun, 19 May 2019 00:05:22 +0000
Message-ID: <61684.c493716010@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493716010
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the default.nix when built only fails for 2.6 with the change; calling `nix-build` builds for `2_4`, `2_5` and `2_6`.
