From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 20:49:16 +0000
Message-ID: <41111.c392287321@nixpkgs.nixlore.dev>
In-Reply-To: <41111@nixpkgs.nixlore.dev>
References: <41111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111#issuecomment-392287321
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 if I remove this `CC := gcc` line entirely than nothing else is necessary - that line doesn't seem be deferring to the environment variable in my nix-shell.
