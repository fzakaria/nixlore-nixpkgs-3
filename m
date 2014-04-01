From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Tue, 01 Apr 2014 05:23:20 +0000
Message-ID: <1903.c39171894@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-39171894
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric it actually generates a list of dependencies, however it doesn't render any expressions for dependencies itself unless explicitly asked for (because most likely they are already in `python-packages.nix`)

regarding pypi2nix — why we need to write json files instead of json expressions? and how does it handle native dependencies?
