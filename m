From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.entrypoints: Fix buildInputs
Date: Wed, 25 Apr 2018 05:35:12 +0000
Message-ID: <39449.c384165887@nixpkgs.nixlore.dev>
In-Reply-To: <39449@nixpkgs.nixlore.dev>
References: <39449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39449#issuecomment-384165887
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I didn't notice anything functional, maybe nix can deal with lists in buildInputs?

`stdenv.mkDerivation` handles lists in lists, but the Python function `requiredPythonModules` cannot.
