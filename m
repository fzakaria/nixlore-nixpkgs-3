From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Add hdf4 support
Date: Mon, 29 May 2017 17:19:41 +0000
Message-ID: <26039.c304703702@nixpkgs.nixlore.dev>
In-Reply-To: <26039@nixpkgs.nixlore.dev>
References: <26039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26039#issuecomment-304703702
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I split hdf4 up into bin/dev/out. I had to manually specify `postInstall =''moveToOutput bin "$bin"''` however, because otherwise the build would fail. Not exactly sure if this is the correct way to do it, as the `dev` output was dealt with automatically.
