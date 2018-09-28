From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Clean up Gemfile
Date: Fri, 28 Sep 2018 11:17:55 +0000
Message-ID: <47310.c425404416@nixpkgs.nixlore.dev>
In-Reply-To: <47310@nixpkgs.nixlore.dev>
References: <47310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47310#issuecomment-425404416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be possible: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundled-common/default.nix#L82
The downside is that it make it easier to not keep bundix in sync with the Gemfile. There might be a way to check bundlerEnv though. Maybe this is already the case.
