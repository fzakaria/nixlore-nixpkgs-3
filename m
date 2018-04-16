From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitLocal uses an incorrect way to get the git directory
Date: Mon, 16 Apr 2018 18:52:03 +0000
Message-ID: <10873.c381710405@nixpkgs.nixlore.dev>
In-Reply-To: <10873@nixpkgs.nixlore.dev>
References: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873#issuecomment-381710405
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git diff HEAD` or `git diff --staged` + `builtins.fetchgit` sounds like the way to go!
