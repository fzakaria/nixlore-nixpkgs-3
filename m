From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: make available as an application
Date: Sat, 31 Mar 2018 13:14:59 +0000
Message-ID: <38220.c377692241@nixpkgs.nixlore.dev>
In-Reply-To: <38220@nixpkgs.nixlore.dev>
References: <38220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38220#issuecomment-377692241
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or is this just something that doesn't really matter? I found it confusing that when I wanted to try magic wormhole, it wasn't available with `nix-shell -p magic-wormhole` but I needed to first realize that it's actually a Python package so it's available as `nix-shell -p pythonPackages.magic-wormhole`.
