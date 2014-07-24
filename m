From: "humanitiesNerd" <humanitiesNerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [documentation] misleading section in the manual
Date: Thu, 24 Jul 2014 03:18:02 +0000
Message-ID: <2715.c49963266@nixpkgs.nixlore.dev>
In-Reply-To: <2715@nixpkgs.nixlore.dev>
References: <2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2715#issuecomment-49963266
X-GitHub-Login: humanitiesNerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second what @third3ye says.

To a beginner the distinction between a channel and a downloaded tar.tgz file is blurry.

"Assuming that you have downloaded and unpacked a release of Nix Packages" is not enough. The vanilla installation instructions make you install using the channel and the possibility to download a tar.tgz isn't touched before.

It should start with the simplest option, that is 

nix-env -qa
nix-env -qa --description
nix-env -qas
nix-env -qs a-single-package

Then the possibility to use prebuilt binaries should be introduced

The possibility to use several sources of nix expressions should be introduced later.
