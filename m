From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.DBDPg and thus Hydra fails to build
Date: Wed, 30 May 2018 07:53:26 +0000
Message-ID: <41199.c393065495@nixpkgs.nixlore.dev>
In-Reply-To: <41199@nixpkgs.nixlore.dev>
References: <41199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41199#issuecomment-393065495
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ledettwy It is not a release blocking build. Here are the constituents: https://hydra.nixos.org/job/nixos/release-18.03/tested#tabs-constituents

I'm more curious how it ever worked. I can't really imagine that it hasn't changed since the sandbox was enabled on Hydra.
