From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 14:04:50 +0000
Message-ID: <44515.c410719309@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410719309
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really appreciate you looking at this :)

Found an undeclared python3 dependency for that test file; also made it optional so it won't break the build. Pushed a commit fixing this.

When cloning, use the 'sirio' branch since this work is not pushed to 'master' yet:

`git clone --branch=sirio https://github.com/siriobalmelli/nonlibc.git`
