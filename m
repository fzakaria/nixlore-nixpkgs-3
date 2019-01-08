From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsvg: init at 0.1.4
Date: Tue, 08 Jan 2019 02:27:22 +0000
Message-ID: <53581.c452152730@nixpkgs.nixlore.dev>
In-Reply-To: <53581@nixpkgs.nixlore.dev>
References: <53581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53581#issuecomment-452152730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not have any formal policy against adding old software but since this has been abandoned so long ago, it is quite probable there are many security issues not fixed.

Parity with AUR is not really our goal but if you find any of the packages depending on libsvg useful and want to use Nixpkgs to install it, that should be sufficient reason to include it into the package set.

More in-depth analysis would also weigh the expected future maintenance costs (more removed functions needing patching) and clutter against the usefulness of the package to other users and other subjective factors. [NUR](https://github.com/nix-community/NUR) or personal overlays might be a good alternative to main nixpkgs repository in some cases.
