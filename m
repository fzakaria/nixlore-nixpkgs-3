From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to use lib.optional keys with configuration.nix
Date: Mon, 21 Mar 2016 08:17:50 +0000
Message-ID: <14097.c199168413@nixpkgs.nixlore.dev>
In-Reply-To: <14097@nixpkgs.nixlore.dev>
References: <14097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14097#issuecomment-199168413
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building all combination of flags is certainly going to just just explode. But maybe we could opt for N+1 extra builds? build each flag separately and build all flags together? Unless they are mutually exclusive?
Should the package provide common configurations?
