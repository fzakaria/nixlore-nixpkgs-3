From: "andrewthad" <andrewthad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Tue, 18 Feb 2020 22:04:36 +0000
Message-ID: <40128.c587926194@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-587926194
X-GitHub-Login: andrewthad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There isn't any nix file in the repo for building it, but https://github.com/andrewthad/vex-instantiate is another super minimal example of a library that `cabal build` (3.0) can build, but as of November 15, 2019, I don't think nix was able to.
