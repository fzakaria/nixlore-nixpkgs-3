From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Cloud image breaks sudo on upgrade to 19.03
Date: Wed, 24 Apr 2019 19:57:22 +0000
Message-ID: <60177.c486402145@nixpkgs.nixlore.dev>
In-Reply-To: <60177@nixpkgs.nixlore.dev>
References: <60177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60177#issuecomment-486402145
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also post what your config looked like before the ```nixos-rebuild switch```? It may have been missing the ```security.googleOsLogin.enable``` option.
