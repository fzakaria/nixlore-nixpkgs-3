From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 14:17:59 +0000
Message-ID: <12653.c176203575@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-176203575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: Checking `outputName` isn't enough, as the default output has the same name as one of the "choosable" outputs. I originally wanted to _change_ `outputName` instead of introducing `outputUnspecified`, but that had adverse effects on `nix-env`.
