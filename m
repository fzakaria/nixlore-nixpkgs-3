From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl sources cannot be downloaded
Date: Fri, 05 Feb 2016 15:16:19 +0000
Message-ID: <12816.c180396099@nixpkgs.nixlore.dev>
In-Reply-To: <12816@nixpkgs.nixlore.dev>
References: <12816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12816#issuecomment-180396099
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Thanks for the temporary workaround. Using `nix-prefetch-url http://SOME_MIRROR_I_FOUND_WITH_GOOGLE/curl-7.45.0.tar.bz2` did it for me.
