From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops 1.4 is broken
Date: Thu, 01 Dec 2016 14:08:05 +0000
Message-ID: <20823.c264181555@nixpkgs.nixlore.dev>
In-Reply-To: <20823@nixpkgs.nixlore.dev>
References: <20823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20823#issuecomment-264181555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it cannot find python C extensions for sqlite3. Looking at the nix expression for the package it should actually use pysqlite instead of sqlite from python stdlib.
