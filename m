From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Sat, 03 Feb 2018 20:35:44 +0000
Message-ID: <31327.c362852184@nixpkgs.nixlore.dev>
In-Reply-To: <31327@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#issuecomment-362852184
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dirty solution for non-list `IDRIS_LIBRARY_PATH` is to symlink-merge user-provided and system library paths into a temporary directory on start…
