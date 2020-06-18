From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Use a proper type for unit paths
Date: Thu, 18 Jun 2020 22:00:20 +0000
Message-ID: <75510.c646327145@nixpkgs.nixlore.dev>
In-Reply-To: <75510@nixpkgs.nixlore.dev>
References: <75510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75510#issuecomment-646327145
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a pointer on IRC that some modules add `"/run/wrappers" there to add `/run/wrappers/bin` into unit paths `$PATH` (the IPFS module for example).

Will file a PR shortly.
