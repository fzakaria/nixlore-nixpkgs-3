From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl broken on darwin
Date: Thu, 25 Feb 2016 06:14:25 +0000
Message-ID: <13401.c188631957@nixpkgs.nixlore.dev>
In-Reply-To: <13401@nixpkgs.nixlore.dev>
References: <13401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13401#issuecomment-188631957
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar openssl builds just fine now. I did the silly mistake of wanting to try this via `nix-env -i nodejs_5-x` which is how I initially noticed the problem but that lead to compilation that went on through the whole night and still has not fnished ..

Anyway .. `nix-shell -p openssl` just finished without any issue and installed `openssl-1.0.1-r`
