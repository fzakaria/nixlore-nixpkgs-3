From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-sqlite3: 2.0.9 -> 5.0.1
Date: Thu, 09 Jan 2020 17:26:53 +0000
Message-ID: <77295.c572666733@nixpkgs.nixlore.dev>
In-Reply-To: <77295@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295#issuecomment-572666733
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My testing methodology has been insufficient to catch the build failure. I've been running `nix-shell -I nixpkgs=$NIXGIT ocamlPackages_latest.ocaml_sqlite3`,  `nix-shell -I nixpkgs=$NIXGIT ocamlPackages.ocaml_sqlite3`, and depending on it in the .nix for a project that accesses a database using the 5.x api.
