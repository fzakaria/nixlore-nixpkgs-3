From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kibana permission denied
Date: Thu, 30 Aug 2018 04:16:50 +0000
Message-ID: <44080.c417184704@nixpkgs.nixlore.dev>
In-Reply-To: <44080@nixpkgs.nixlore.dev>
References: <44080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44080#issuecomment-417184704
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's okay now
```base
export BABEL_CACHE_PATH=$(pwd)/.babelcache.json
[larluo@larluo-nixos:~/my-env]$ cat nix.conf/kibana-6.2.4/kibana.yml.template 
path.data: ${_id_data}/data
```
