From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-sugar: 0.9.0 -> 0.9.1
Date: Thu, 08 Feb 2018 17:38:57 +0000
Message-ID: <34738.c364189890@nixpkgs.nixlore.dev>
In-Reply-To: <34738@nixpkgs.nixlore.dev>
References: <34738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34738#issuecomment-364189890
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of packages `nox-review` wants to compile:
```
python27Packages.zerobin python36Packages.zerobin python36Packages.pytest-sugar python36Packages.cheroot python27Packages.portend mnemosyne python36Packages.ws4py python27Packages.WSME tribler python27Packages.cherrypy flexget python36Packages.WSME python36Packages.bugseverywhere python27Packages.bugseverywhere python36Packages.cherrypy python27Packages.ws4py python27Packages.cheroot python27Packages.pytest-sugar python36Packages.portend
```
All but tribbler and flexget compile just fine after the update. The other two were also broken before.
