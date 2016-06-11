From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: updated docs for goPackages after rework
Date: Sat, 11 Jun 2016 12:18:19 +0000
Message-ID: <16129.c225357522@nixpkgs.nixlore.dev>
In-Reply-To: <16129@nixpkgs.nixlore.dev>
References: <16129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16129#issuecomment-225357522
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that changing the order of outputs has impact on the way things work when the package is added into `buildInputs`. It's described in nixpkgs manual, multiple-output section (not on stable yet).
