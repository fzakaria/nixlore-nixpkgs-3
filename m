From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: let name default to ${pname}-${version}
Date: Fri, 03 Nov 2017 17:50:47 +0000
Message-ID: <31173.c341778965@nixpkgs.nixlore.dev>
In-Reply-To: <31173@nixpkgs.nixlore.dev>
References: <31173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31173#issuecomment-341778965
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, do you want to replace the usage of fetchurl with fetchPypi? If so, why?

To easily fetch another version. See e.g. https://github.com/NixOS/nixpkgs/commit/a3e524054fcb129a71c4bf35cffba67e983fe1af#diff-9a467ecbd5ed7def480033cf9289509aR9
