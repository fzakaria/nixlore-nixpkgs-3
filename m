From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 20:19:44 +0000
Message-ID: <11279.c159989721@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159989721
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Thank you for the feedback! The nix version discrepancy between instantiate/realise had slipped me by, I'll try to fix that. And of course the other, more obvious bugs you pointed out.

Yeah, my use case is just that, those machines that are not really part of a cluster/network of machines, and that needs to be managed independently but still in a nice centralised fashion.

The automatic updates, are these the security updates? How is that handled for ordinary, local, `nixos-rebuild`?
