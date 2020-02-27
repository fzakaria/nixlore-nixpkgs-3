From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Guix] msbuild outdated mono dependencies?
Date: Thu, 27 Feb 2020 17:41:08 +0000
Message-ID: <81194.c592086491@nixpkgs.nixlore.dev>
In-Reply-To: <81194@nixpkgs.nixlore.dev>
References: <81194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81194#issuecomment-592086491
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, just got it: The nuget.nix file defines multiple versions for many deps, e.g.
system.reflection.metadata version 1.4.2 and 1.6.0 are defined.

I'll try again later then.

I assume that Nuget is capable of registering multiple versions, correct?
