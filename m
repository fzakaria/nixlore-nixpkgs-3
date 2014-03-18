From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for running nixos tests in containers, instead of VM
Date: Tue, 18 Mar 2014 13:12:32 +0000
Message-ID: <1916.c37930367@nixpkgs.nixlore.dev>
In-Reply-To: <1916@nixpkgs.nixlore.dev>
References: <1916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1916#issuecomment-37930367
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But such tests wouldn't work in Nix/Hydra since you can't start a container in a Nix build.
