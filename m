From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Wed, 23 Nov 2016 18:22:58 +0000
Message-ID: <20631.c262593717@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262593717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaiter: Great!

BTW, do you know about overrideDerivation (https://nixos.org/nixpkgs/manual/#sec-pkg-overrideDerivation)? It seems like a good solution to use until this is solved upstream (either opencv or nixpkgs). You add it to ~/.nixpkgs/config.nix (or /etc/nixos/configuration.nix) and it applies to any nixpkgs version you use. IOW, you don't have to build from your nixpkgs clone to have the fix on your systems.
