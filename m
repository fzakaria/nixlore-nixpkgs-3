From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 08:34:46 +0000
Message-ID: <61575.c3158242149@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3158242149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. We treat it as cross-compiling, but many compilers don't. They can't make a distinction between a host and a target that have the same arch, os and libc, and only differ in whether they compile static or not.

On Matrix we recently had the idea of fixing this by setting the vendor component of a triple differently whenever Nixpkgs platforms differ.  Initial experiments suggest it would solve this problem.
