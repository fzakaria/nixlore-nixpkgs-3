From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra package, NixOS service, and NixOS VM test?
Date: Fri, 24 Apr 2015 05:44:33 +0000
Message-ID: <7504.c95807217@nixpkgs.nixlore.dev>
In-Reply-To: <7504@nixpkgs.nixlore.dev>
References: <7504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7504#issuecomment-95807217
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I agree, but nix itself has a package in nixpkgs (somewhat duplicated, unfortunately), right? It just seems like a strange line to draw. We're used to finding all packages/services from everywhere in here and many people don't even know how to import services from elsewhere. To me at least, there'd be value just from the sake of increasing accessibility of hydra. I've been trying to deploy a private one recently and I've seen several other people struggle with the same thing. No stable release just means we could call it `hydraUnstable` if necessary :smile: 

I guess this all ties into the bigger question of "what does the world look like when people start realizing how good nix is and include nix builds in their repos?" I'd imagine it'll be quite different from the way it looks right now, but there's still a big benefit to having the entire world's dependency/metadata structure in one place as opposed to thousands of different repos. That might mean that the metadata/dependency information will always be duplicated, even if the build data might not?
