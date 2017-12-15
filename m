From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Fri, 15 Dec 2017 11:35:48 +0000
Message-ID: <32651.c351984646@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-351984646
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This… doesn't build (it doesn't even have a sha256 for the fetchgit), uses an *older* commit of the same master branch, uses GTK2 instead of GTK3, doesn't have a clear description, doesn't have a clean commit history. I'm not sure what to do with this at all, save for fixing my own derivation to stick cmake in nativeBuildInputs.
