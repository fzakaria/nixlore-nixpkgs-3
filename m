From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.1 -> 3.3
Date: Sat, 16 Mar 2019 16:14:13 +0000
Message-ID: <55985.c473558555@nixpkgs.nixlore.dev>
In-Reply-To: <55985@nixpkgs.nixlore.dev>
References: <55985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55985#issuecomment-473558555
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nathyong, thanks for contributing and sorry for the wait!

Would you mind adding a deprecation error in `pkgs/top-level/aliases.nix` for the old attribute name? Preferably with some minimal information that tells the users of the old package what they need to expect, ie. that both the package and font names changed. You can see examples of how to do this by searching for `throw` in that file. I think that would be the best possible user experience in this case.

Thanks again!
