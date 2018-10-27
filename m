From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09 incompatible with 18.03 ddclient configuration
Date: Sat, 27 Oct 2018 18:24:43 +0000
Message-ID: <49258.c433644031@nixpkgs.nixlore.dev>
In-Reply-To: <49258@nixpkgs.nixlore.dev>
References: <49258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49258#issuecomment-433644031
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm it looks like the module is in a weird state anyway. The config file, which is produced at the moment, doesn't look very useful, as all options will be applied to all domains likewise. So only one protocol can be used in nixos at the moment. If I am not mistaken I will need to change that into a config per domain, with a global part.
