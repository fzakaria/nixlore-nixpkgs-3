From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uwsgi: python{2,3}Packages ignore PropagatedBuildInputs of inputs
Date: Sat, 01 Jul 2017 10:05:56 +0000
Message-ID: <13060.c312423230@nixpkgs.nixlore.dev>
In-Reply-To: <13060@nixpkgs.nixlore.dev>
References: <13060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13060#issuecomment-312423230
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp this is the setup i am running for my custom python application:

* configuration: http://cgit.euer.krebsco.de/stockholm/tree/makefu/2configs/deployment/mycube.connector.one.nix
* application package: http://cgit.euer.krebsco.de/stockholm/tree/makefu/5pkgs/mycube-flask/default.nix
