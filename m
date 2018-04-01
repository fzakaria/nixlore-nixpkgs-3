From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undefined variable 'placeholder' after pipewire cleanup
Date: Sun, 01 Apr 2018 12:29:54 +0000
Message-ID: <38285.c377783461@nixpkgs.nixlore.dev>
In-Reply-To: <38285@nixpkgs.nixlore.dev>
References: <38285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38285#issuecomment-377783461
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh, ignore my comment about nixpkgs-unstable. That is only relevant for nixos.

I don't know exactly how `nix-env -u` behaves but it's possible you have to update both channels to avoid the error. Note the ee28e35ba37 (root channel) in the path of the error.
