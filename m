From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 12 May 2019 08:17:24 +0000
Message-ID: <61348.c491575203@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-491575203
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As i am still newbie to nix and nixos, i have some doubts:
- Is it ok to depend on specific version of llvm libraries?
- Is it ok to add depends for compiler or should i resolve qtc need for clang plugins in some other way?
- What is preferred method to change package sources? Instead of substituteInPlace i may create yet another .patch file.
- Is there a name convention for .patch files?
