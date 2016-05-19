From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Thu, 19 May 2016 15:40:02 +0000
Message-ID: <15469.c220364360@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-220364360
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: replacing fetchgit with fetchFromGitHub - now would be the perfect time
Getting the replace right would be a bit harder though and we still lack a `nix-prefetch-fromgithub` so I don't know an easy way to automatically get the hashes (maybe generate the fetchFromGitHub derivation with a fake hash, build it and parse the error to get the real hash?)
