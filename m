From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix hashes
Date: Mon, 29 Jul 2019 13:21:30 +0000
Message-ID: <65468.c515988557@nixpkgs.nixlore.dev>
In-Reply-To: <65468@nixpkgs.nixlore.dev>
References: <65468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65468#issuecomment-515988557
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `pkgs/applications/version-management/gitlab/update.py` should reproduce this, it runs vgo2nix in the gitaly source dir.
