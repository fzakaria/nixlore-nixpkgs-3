From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 20 Aug 2019 09:07:53 +0000
Message-ID: <66534.c522925932@nixpkgs.nixlore.dev>
In-Reply-To: <66534@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#issuecomment-522925932
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think dropping the module is necessary, but instead include a simple module which adds the package to `udev.packages` and `environment.systemPackages`

A bit like https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/light.nix
