From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyrsistent: 0.14.11 -> 0.15.1
Date: Sat, 04 May 2019 12:55:25 +0000
Message-ID: <60734.c489324524@nixpkgs.nixlore.dev>
In-Reply-To: <60734@nixpkgs.nixlore.dev>
References: <60734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60734#issuecomment-489324524
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks downstream package `pythonPackages.poetry`, which insists on wanting `pyrsistent<0.15.0,>=0.14.2` even if `poetry` is bumped to its latest version, `0.12.15`.
