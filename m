From: "aespinosa" <aespinosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby, bundix: bundlerEnv-based packages installs Gemfiles in ~/.nix-profile
Date: Thu, 15 Oct 2015 22:17:48 +0000
Message-ID: <10177.c148539008@nixpkgs.nixlore.dev>
In-Reply-To: <10177@nixpkgs.nixlore.dev>
References: <10177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10177#issuecomment-148539008
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file is actually being referenced  in the bin/script-name. But I'm also not sure if its needed at the nix-profile.

Maybe do something similar to goPackages where the outputs are out (for dependencies) and bin for actual binaries.
