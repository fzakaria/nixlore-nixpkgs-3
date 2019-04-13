From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Sat, 13 Apr 2019 14:36:18 +0000
Message-ID: <49595.c482814436@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-482814436
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The principle of removing duplication is good, but the go-specific heuristic should be moved inside of buildGoPackage so that it doesn't complicate all of nixpkgs.

Is that something you would agree to pursue @Synthetica9 ? Otherwise this PR should be closed.
