From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.applicationinsights: init at 0.11.9
Date: Sun, 02 Jun 2019 02:51:20 +0000
Message-ID: <62163.c497994022@nixpkgs.nixlore.dev>
In-Reply-To: <62163@nixpkgs.nixlore.dev>
References: <62163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62163#issuecomment-497994022
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please call packages from `pkgs/top-level/python-packages.nix`
> 
> Yea, got used to doing version bumps/patches forgot about adding the top-level entries, all fixed now :) @worldofpeace

Thanks, let's see if it builds everywhere :+1: 

@GrahamcOfBorg build python37.pkgs.applicationinsights python36.pkgs.applicationinsights python35.pkgs.applicationinsights python.pkgs.applicationinsights pypy.pkgs.applicationinsights python37.pkgs.portalocker python36.pkgs.portalocker python35.pkgs.portalocker python.pkgs.portalocker
pypy.pkgs.portalocker
