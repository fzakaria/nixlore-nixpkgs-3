From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep 0.5.0 build broken on Darwin
Date: Wed, 22 Mar 2017 22:24:40 +0000
Message-ID: <23972.c288558806@nixpkgs.nixlore.dev>
In-Reply-To: <23972@nixpkgs.nixlore.dev>
References: <23972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23972#issuecomment-288558806
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still a issue for you? I think you can force a local build with `nix-build -A rustPlatform.rustRegistry --check`.
http://hydra.nixos.org/build/50577913
