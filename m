From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix determinism with leaveDotGit
Date: Sun, 02 Nov 2014 22:06:40 +0000
Message-ID: <4767.c61426047@nixpkgs.nixlore.dev>
In-Reply-To: <4767@nixpkgs.nixlore.dev>
References: <4767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4767#issuecomment-61426047
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, then death to the index. There's no use trying to tweak the values, because it will probably result in a dirty index as before (or worst).
