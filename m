From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Tue, 04 Feb 2020 18:00:38 +0000
Message-ID: <78482.c582037564@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-582037564
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is there in the RC1

I could only find lldb.rst, but not lldb.1 (in the repository and the lldb-archive).
The build also fails for me with

> install: cannot stat '../docs/lldb.1': No such file or directory

when building via nix-review or nix-build on your fork
