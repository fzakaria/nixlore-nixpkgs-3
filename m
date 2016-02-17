From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uwsgi: python{2,3}Packages ignore PropagatedBuildInputs of inputs
Date: Wed, 17 Feb 2016 19:48:12 +0000
Message-ID: <13060.c185373312@nixpkgs.nixlore.dev>
In-Reply-To: <13060@nixpkgs.nixlore.dev>
References: <13060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13060#issuecomment-185373312
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The dependencies are coming from flask itself which is coming from upstream pythonPackages . `pkgs.my-flask-app` is actually a derivation i built via `buildPythonPackage` and added it to the pkgs namespace via `nixpkgs.config.packageOverrides`.
