From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add crypto options
Date: Sun, 10 Jun 2018 15:35:34 +0000
Message-ID: <41798.c396058322@nixpkgs.nixlore.dev>
In-Reply-To: <41798@nixpkgs.nixlore.dev>
References: <41798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41798#issuecomment-396058322
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij variant with kexAlgorithms set to null not worked, error - 
`error: The option value `programs.ssh.kexAlgorithms' in `/home/test/src_nix/nixpkgs/nixos/modules/programs/ssh.nix' is not of type `list of strings'.`
I do not plan to add all the options )
