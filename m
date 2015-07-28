From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISO boot: frequent graphics problems
Date: Tue, 28 Jul 2015 11:19:05 +0000
Message-ID: <4659.c125564369@nixpkgs.nixlore.dev>
In-Reply-To: <4659@nixpkgs.nixlore.dev>
References: <4659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4659#issuecomment-125564369
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ISOs now have `nomodeset` and blacklist the `nouveau` kernel module (6948c3ab80797770bc584e521b5c5a8ca02b495e).
