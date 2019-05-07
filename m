From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.Po4a affects g++
Date: Tue, 07 May 2019 17:04:21 +0000
Message-ID: <61035.c490165681@nixpkgs.nixlore.dev>
In-Reply-To: <61035@nixpkgs.nixlore.dev>
References: <61035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61035#issuecomment-490165681
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's the problem, user-env-packages only affects nix-env/systemPackages. Without that nix-shell and builds are still affected by the propagated compiler (or other build tools).
