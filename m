From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers: containers/*/var/empty not removable, even by root
Date: Mon, 17 Jun 2019 14:38:43 +0000
Message-ID: <63028.c502710722@nixpkgs.nixlore.dev>
In-Reply-To: <63028@nixpkgs.nixlore.dev>
References: <63028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63028#issuecomment-502710722
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already removed the container by removing the declarative configuration from my `configuration.nix`. The state is still there, but maybe `nixos-container destroy` don't work in this case?
