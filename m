From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive's updmap fails with "can't locate TeXLive/TMUtils.pm" in @INC
Date: Sat, 21 Mar 2015 20:17:18 +0000
Message-ID: <6764.c84448893@nixpkgs.nixlore.dev>
In-Reply-To: <6764@nixpkgs.nixlore.dev>
References: <6764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6764#issuecomment-84448893
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use `substituteAllInPlace $out/libexec/*/updmap --replace 'kpsewhich -var-value=TEXMFROOT' $out` in `aggregate.nix`, but I got a permission error. Where is the correct place to modify updmap?
