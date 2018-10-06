From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: init at 0.24.0
Date: Sat, 06 Oct 2018 06:44:12 +0000
Message-ID: <47864.c427551101@nixpkgs.nixlore.dev>
In-Reply-To: <47864@nixpkgs.nixlore.dev>
References: <47864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47864#issuecomment-427551101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should have package attribute names ending in `-bin` unless we really want to have both package variants. Once we are able to build from source ideally we no longer need the other one with a few exception like firefox. However once we a have a `-bin` suffix we need to continue to support it or put it in `pkgs/top-level/aliases.nix`. There should be better ways to track whether a package is build from source or not.
