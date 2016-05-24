From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/build-vms.nix: respect path to access pkgs
Date: Tue, 24 May 2016 08:49:42 +0000
Message-ID: <15659.c221205665@nixpkgs.nixlore.dev>
In-Reply-To: <15659@nixpkgs.nixlore.dev>
References: <15659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15659#issuecomment-221205665
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? Generally Nixpkgs should not use `<nixpkgs>` to refer to itself.
