From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 14:01:49 +0000
Message-ID: <69088.c533144887@nixpkgs.nixlore.dev>
In-Reply-To: <69088@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#issuecomment-533144887
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

````
$nix-shell --pure -p nix
[nix-shell:~]$ nix-build ~/src/nixpkgs/ -A webmacs
/nix/store/7hp7vaai1lxmrfmf0hrz078sjnzqgk72-webmacs-0.8
````

I've run it in a pure shell, it's the same hash as the one you observe ... what else can I try to reproduce the error?
