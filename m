From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git does not handle submodules with spaces
Date: Fri, 04 May 2018 15:37:14 +0000
Message-ID: <39956.c386639897@nixpkgs.nixlore.dev>
In-Reply-To: <39956@nixpkgs.nixlore.dev>
References: <39956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39956#issuecomment-386639897
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference:

This is the repro case `nix-prefetch-git --url "https://github.com/Carthage/Carthage.git" --rev c6952b87ce11a14cf17eccb829598c4ff538b140 --fetch-submodules`
