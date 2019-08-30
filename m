From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.cherrypy fails to build on 19.03
Date: Fri, 30 Aug 2019 18:18:00 +0000
Message-ID: <65333.c526699435@nixpkgs.nixlore.dev>
In-Reply-To: <65333@nixpkgs.nixlore.dev>
References: <65333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65333#issuecomment-526699435
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there some workaround tried something like that:
    (let newpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) {};
     in
       newpkgs.flexget)

also with cherrypy but it does not work... some overwrite attribute magic?
