From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add fileContents function
Date: Mon, 01 Aug 2016 09:43:15 +0000
Message-ID: <17357.c236535940@nixpkgs.nixlore.dev>
In-Reply-To: <17357@nixpkgs.nixlore.dev>
References: <17357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17357#issuecomment-236535940
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found another one at pkgs/top-level/make-tarball.nix:18

Nice catch, I added a commit for that and rebased on master because there was a conflict in the version module.
