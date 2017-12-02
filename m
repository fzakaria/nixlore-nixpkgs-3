From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.setuptools: 36.7.1 -> 38.2.3
Date: Sat, 02 Dec 2017 11:02:48 +0000
Message-ID: <32244.c348684663@nixpkgs.nixlore.dev>
In-Reply-To: <32244@nixpkgs.nixlore.dev>
References: <32244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32244#issuecomment-348684663
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [changelog](https://github.com/pypa/setuptools/blob/master/CHANGES.rst), this may break some packages: 
> In order to support deterministic builds, Setuptools no longer allows packages to declare install_requires as unordered sequences (sets or dicts).
