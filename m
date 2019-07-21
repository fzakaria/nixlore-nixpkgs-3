From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: Fix build
Date: Sun, 21 Jul 2019 18:33:16 +0000
Message-ID: <65228.c513577089@nixpkgs.nixlore.dev>
In-Reply-To: <65228@nixpkgs.nixlore.dev>
References: <65228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65228#issuecomment-513577089
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg it still works. I assume that the last QT update maybe changed some CMake paths, but as the scripts use these paths internally everything seems to be fine.
