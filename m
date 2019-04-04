From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.purescript fails to build
Date: Thu, 04 Apr 2019 13:34:01 +0000
Message-ID: <56025.c479898838@nixpkgs.nixlore.dev>
In-Reply-To: <56025@nixpkgs.nixlore.dev>
References: <56025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56025#issuecomment-479898838
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recommended way to install purescript is through `nix-env -i purescript` (see https://github.com/NixOS/nixpkgs/pull/57927). 

Relaxing the dependency bounds for building `haskellPackages.purescript` would have to be reported on upstream.

Closing this, but please to ping me if you encounter any further issue
