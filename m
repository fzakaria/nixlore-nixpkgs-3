From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Fri, 19 Oct 2018 10:21:36 +0000
Message-ID: <48122.c431317330@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-431317330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few use case for non-NixOS users might be: 

- building NixOS VMs with `nixos-build-vms`
- Using `nixos-enter` for nixos containers or existing installations on the same machine
- Remotely to deploy a nixos system with `nixos-rebuild`
