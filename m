From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amazon-image.nix does not take in account for NVMe-only EC2
Date: Fri, 08 May 2020 15:12:31 +0000
Message-ID: <72274.c625863561@nixpkgs.nixlore.dev>
In-Reply-To: <72274@nixpkgs.nixlore.dev>
References: <72274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72274#issuecomment-625863561
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems be fixed for me with PR #86060 when I set `nixosAmiVersion = "20.03";` (an option I added in https://github.com/NixOS/nixops/pull/972/commits/eacd6000b2c42b9b52e49f972be8f73e74004c59 but it hasn't made it into `nixops` yet).
