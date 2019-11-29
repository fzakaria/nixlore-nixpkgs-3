From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Fri, 29 Nov 2019 06:52:55 +0000
Message-ID: <74274.c559680098@nixpkgs.nixlore.dev>
In-Reply-To: <74274@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#issuecomment-559680098
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s up to you, as maintainer of these packages: do you want to figure out the right installation parameters for these architectures that you don’t use, or just claim that the package is only available for the architecture that you use.

Minor notes:

 - [eigen-0.1.5](https://github.com/owlbarn/eigen/releases/tag/0.1.5) is out
 - You don’t have to “substituteInPlace” to change the compilation flags: simply setting the “EIGEN_FLAGS” and “OPTFLAGS0” environment variables should be enough.
