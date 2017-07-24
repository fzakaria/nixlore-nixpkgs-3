From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Mon, 24 Jul 2017 16:57:03 +0000
Message-ID: <18194.c317485851@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-317485851
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I'm still seeing the error about not finding `<stdexcept>`, even with nixpkgs rev `adb178c0e5e7fea2bd2bfa8def7d4bd1d841b327` (Jul 18, 2017). Are we sure that `gdal` is fixed on OSX?
