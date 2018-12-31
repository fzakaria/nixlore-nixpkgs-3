From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable broken by missing `pname` attribute in vim-plugins
Date: Mon, 31 Dec 2018 13:00:23 +0000
Message-ID: <53112.c450643243@nixpkgs.nixlore.dev>
In-Reply-To: <53112@nixpkgs.nixlore.dev>
References: <53112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53112#issuecomment-450643243
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, should be fixed with #53121. Sorry for the breakage! Its hard to predict all the possible ways people may be using `vim-utils.nix`. We need more tests. I've added your example as a test to make sure this doesn't happen again.
