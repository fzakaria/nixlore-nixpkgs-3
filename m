From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Sat, 20 May 2017 21:56:36 +0000
Message-ID: <12743.c302901151@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-302901151
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone interested in the future
https://github.com/NixOS/nixpkgs/commit/41ea71a3475174daba0708dae2b365c2dd6f5d30 for service change
https://github.com/Fuuzetsu/jenkinsPlugins2nix for generator

plugins are not added to nixpkgs, you are intended to run the generator yourself. It will recursively pull in dependencies as well.
