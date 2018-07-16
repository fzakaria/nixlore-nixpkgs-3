From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with package collisions
Date: Mon, 16 Jul 2018 09:56:46 +0000
Message-ID: <43573.c405199210@nixpkgs.nixlore.dev>
In-Reply-To: <43573@nixpkgs.nixlore.dev>
References: <43573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43573#issuecomment-405199210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way what is kind of dependencies, that pip installs while installing some package? As far as I get they can also be fetched by pip-compile from pip-tools, or by pip show, when a package is installed. Is it synonym to _propagatedBuildInputs_ but without C libraries? or What? Could it be that my_numpy will be considered as that kind of dependency?
