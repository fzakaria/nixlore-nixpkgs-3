From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Fri, 05 Jan 2018 01:42:53 +0000
Message-ID: <31871.c355450511@nixpkgs.nixlore.dev>
In-Reply-To: <31871@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#issuecomment-355450511
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixxie @FRidh I made a service around jupyterhub [here](https://github.com/acelpb/acelpb/blob/master/modules/jupyter/default.nix).
It's almost functional, I still need to create a basic kernel in tthe pre-start part of the service.

I'm not going to make a pull-request as I believe two open requests is already more than enough but feel free to incorporate my changes or if you want, I can add my changes to your PR.
