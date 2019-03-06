From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Wed, 06 Mar 2019 17:50:32 +0000
Message-ID: <56551.c470207313@nixpkgs.nixlore.dev>
In-Reply-To: <56551@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#issuecomment-470207313
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That how i do on developmnet, but every monday it gets broken from mainstream, so it's not good way how do it.
Also it's impossible such way maintain like 20 computers. Somehow merge mainstream and this PR would me nice. Because i can teach users to do 'nixos rebuild switch' but not doing git fetch, rebase, switch with -I also when they wanna install own package, they also need use nix-env -I
So this is good maybe for me as 
administrator who know linux, but not for 'regular' user.
