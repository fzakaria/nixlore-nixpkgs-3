From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Tue, 12 May 2020 01:55:10 +0000
Message-ID: <86376.c627061005@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-627061005
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got tinygo fixed, ended up just manually constructing a dummy main.go for it's go vendor file.
