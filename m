From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Wed, 18 Dec 2019 22:09:34 +0000
Message-ID: <75031.c567234915@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-567234915
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @Infinisil perhaps it would be cleaner to change API to 
```
submoduleWith { specialArgs, configDefault } listOfModules
```
and make it possible to extend only list of modules argument (and throw if first arg is inconsistent between declarations).
