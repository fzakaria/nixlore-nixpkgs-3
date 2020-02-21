From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Fri, 21 Feb 2020 14:46:32 +0000
Message-ID: <80727.c589683898@nixpkgs.nixlore.dev>
In-Reply-To: <80727@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727#issuecomment-589683898
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, should work now. Closure sizes:
> sphinxsearch on master
> /nix/store/id1lrdwxwwlndsb5w3hr4v69zlhg5i4l-sphinxsearch-2.2.11	  57.2M
> sphinxsearch on pr, enableMysql = false
> /nix/store/8asbjxjxzbilhc25r1mj01zs2slhg71b-sphinxsearch-2.2.11	  57.2M
> sphinxsearch on pr, enableMysql = true (default)
> /nix/store/qjhabpy7dhvs8s3cmhzvzz2kkasvk6p2-sphinxsearch-2.2.11	  73.5M
> sphinxsearch on pr, enableMysql = true, enableXmlpipe2 = true
> /nix/store/z39nqslg1z21x3kc5smxcyqfqpp06ixk-sphinxsearch-2.2.11	  73.8M
