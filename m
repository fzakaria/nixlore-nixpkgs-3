From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install a nixos module?
Date: Thu, 01 May 2014 07:28:07 +0000
Message-ID: <2460.c41887315@nixpkgs.nixlore.dev>
In-Reply-To: <2460@nixpkgs.nixlore.dev>
References: <2460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2460#issuecomment-41887315
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module you added to `nixos/modules/module-list.nix` probably has defined one or more options. To use the module you set one of those options in `/etc/nixos/configuration.nix`. I.e., add `services.newmodule.enable = true`.
