From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: let name default to ${pname}-${version}
Date: Fri, 03 Nov 2017 12:24:55 +0000
Message-ID: <31173.c341689402@nixpkgs.nixlore.dev>
In-Reply-To: <31173@nixpkgs.nixlore.dev>
References: <31173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31173#issuecomment-341689402
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, do you want to replace the usage of `fetchurl` with `fetchPypi`? If so, why?
