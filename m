From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: base-noprelude needs to track the version of base
Date: Fri, 04 May 2018 10:21:55 +0000
Message-ID: <39741.c386560536@nixpkgs.nixlore.dev>
In-Reply-To: <39741@nixpkgs.nixlore.dev>
References: <39741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39741#issuecomment-386560536
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what difficulties you encountered. Every "extra-package" in that YAML file should correspond to a versioned derivation in `hackage-packages.nix` (unless, if the default version is the same already). Just adding the appropriate versions of `base-noprelude` should definitely do the trick.
