From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 06 Feb 2015 13:44:16 +0000
Message-ID: <5623.c73237853@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-73237853
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric ah no, it's just I don't want to update a build environment just to enter it. For example, (before nixos-containers) I used myEnvFun for environments where I would run buildout to make a plone instance. This can take 30 mins plus. I don't want to change that environment once it's been created, unless I really have to ... otherwise libraries may have been garbage collected or otherwise change in a way that breaks the compiled python c-modules in eggs. I like that myEnvFun decouples the creation of the environment from the loading of the environment for this reason.
