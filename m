From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better error reporting for androidenv when changing abiVersion
Date: Wed, 18 May 2016 07:01:55 +0000
Message-ID: <6783.c219942255@nixpkgs.nixlore.dev>
In-Reply-To: <6783@nixpkgs.nixlore.dev>
References: <6783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6783#issuecomment-219942255
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh would a solution be to clean `avdHomeDir` everytime you run nix-build? or maybe create a unique tmp folder for it each time.
