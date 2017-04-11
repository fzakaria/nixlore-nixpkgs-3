From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add aggregate job for a forthcoming nixpkgs-darwin-unstable channel
Date: Tue, 11 Apr 2017 16:27:22 +0000
Message-ID: <24799.c293318581@nixpkgs.nixlore.dev>
In-Reply-To: <24799@nixpkgs.nixlore.dev>
References: <24799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24799#issuecomment-293318581
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some questions:
* Should Nix default to the `nixpkgs-darwin-unstable` channel on OS X?
* Should `nixpkgs-unstable` include Darwin builds?
* Should `nixpkgs-darwin-unstable` include Linux builds?
* If I have a Hydra jobset that I want to test on both Linux and OS X (like Nix or patchelf), should I now include both `nixpkgs` and `nixpkgs-darwin` as jobset inputs?
