From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyrsistent: 0.14.11 -> 0.15.2
Date: Tue, 02 Jul 2019 15:39:23 +0000
Message-ID: <64145.r256980882@nixpkgs.nixlore.dev>
In-Reply-To: <64145@nixpkgs.nixlore.dev>
References: <64145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64145#pullrequestreview-256980882
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64145` failed.
pythonPackages.poetry (python2 version) is broken on master, but with these changes, even the poetry application doesn't build.
