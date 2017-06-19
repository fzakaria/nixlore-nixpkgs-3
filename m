From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Mon, 19 Jun 2017 19:00:26 +0000
Message-ID: <26716.c309534903@nixpkgs.nixlore.dev>
In-Reply-To: <26716@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#issuecomment-309534903
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, that comment was actually for wrong PR. Results for this PR are also positive:

$ nix-shell -p nox --run "nox-review pr 26716"
...
Result in /run/user/1000/nox-review-bmd3mwgi
total 0
lrwxrwxrwx 1 gleber users 57 Jun 19 20:36 result -> /nix/store/lvx8d5cw7nm3780ahw0gvi4h74hj12qf-hex2nix-0.0.5
lrwxrwxrwx 1 gleber users 56 Jun 19 20:36 result-2 -> /nix/store/jizvhrng4p4wqk3wdagr74d8fqavs8vl-elixir-1.4.4
