From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silent mis-continuation of rebuild-switch in face of a (network) failure
Date: Wed, 20 Jan 2016 19:22:12 +0000
Message-ID: <12504.c173331188@nixpkgs.nixlore.dev>
In-Reply-To: <12504@nixpkgs.nixlore.dev>
References: <12504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12504#issuecomment-173331188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's bad error propagation between the phase that builds nix and the following phase that evaluates and builds the nixos configuration itself. I believe there's no connection to the closure-size branch.
