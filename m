From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Thu, 07 May 2020 01:20:53 +0000
Message-ID: <87094.c624974523@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-624974523
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the really basic workflow of "just get a python shell session with an interpreter and some modules available", try the shell section:

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#temporary-python-environment-with-nix-shell

The manual is letting you know that you could, if you wanted to, create an environment in a file at that location and refer to it for re-use later on, but when getting started it probably makes sense to just use the shell for ad-hoc sessions.
