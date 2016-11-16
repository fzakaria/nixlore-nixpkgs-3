From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fetchpypi: fetch tarballs from pypi
Date: Wed, 16 Nov 2016 17:55:41 +0000
Message-ID: <20481.c261020572@nixpkgs.nixlore.dev>
In-Reply-To: <20481@nixpkgs.nixlore.dev>
References: <20481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20481#issuecomment-261020572
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until we have `fetchTarball` with `sha256` [support](https://github.com/NixOS/nixpkgs/pull/16005) I would like to use this script to update the hashes of the packages.

I could integrate it into the `buildPythonPackage` function, but what that function needs first is a version parameter, and converting all packages to use that is going to take time.
