From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Optional tor static builds
Date: Sat, 15 Nov 2014 12:10:47 +0000
Message-ID: <4699.c63170188@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699#issuecomment-63170188
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker This is a stdenv mass-rebuild change, right?

@edolstra NixOS is a system primarily for developers (to comfortably run NixOS you need to understand what you are doing on a junior sysadmin level, preferebaly higher). Being able to create a deployment unit while using the same NixPkgs as for everything else is a thing many developers would actually like. 

@edolstra Would you be more inclined to accept an stdenv adapter that does what you showcased recursively?
