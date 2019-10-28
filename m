From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'fonttools' requires a different Python: 2.7.17 not in '>=3.6'
Date: Mon, 28 Oct 2019 22:18:29 +0000
Message-ID: <72164.c547169785@nixpkgs.nixlore.dev>
In-Reply-To: <72164@nixpkgs.nixlore.dev>
References: <72164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72164#issuecomment-547169785
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nototools` should be a dependency of the `noto-fonts` derivation. I'm not sure where you're seeing the fact that `nototools` needs `noto-fonts` as a dependency. The farthest I've gotten is removing all the errors from the configuration but the build still fails with `incorrect indentation`.
