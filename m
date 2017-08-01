From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Tue, 01 Aug 2017 16:12:07 +0000
Message-ID: <27743.c319418812@nixpkgs.nixlore.dev>
In-Reply-To: <27743@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#issuecomment-319418812
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, this is odd. The errors look like you are missing libc. Can you go in a nix-shell and do something like `echo '#include <stdlib.h>' | cc -E -v` and checkout out the expansion / include paths?
