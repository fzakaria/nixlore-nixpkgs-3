From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pygraphviz: add graphviz path
Date: Tue, 04 Dec 2018 10:49:03 +0000
Message-ID: <51501.c444057244@nixpkgs.nixlore.dev>
In-Reply-To: <51501@nixpkgs.nixlore.dev>
References: <51501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51501#issuecomment-444057244
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` passes. Nothing actually depends on `pygraphviz`. I only know of a soft dependency from `networkx`, which is how I noticed the problem.
