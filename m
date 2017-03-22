From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 22 Mar 2017 07:36:21 +0000
Message-ID: <21321.c288320497@nixpkgs.nixlore.dev>
In-Reply-To: <21321@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#issuecomment-288320497
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased it on origin/master, still works. The requirements.txt seems to be still open. I just wanted to know if I need to declare a worldengine-cli on all-packages.nix so hydra caches it. gdal particularly  takes a while to compile.
