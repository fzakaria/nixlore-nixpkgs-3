From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv does not work
Date: Thu, 15 May 2014 00:55:50 +0000
Message-ID: <2502.c43158193@nixpkgs.nixlore.dev>
In-Reply-To: <2502@nixpkgs.nixlore.dev>
References: <2502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2502#issuecomment-43158193
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm beginning to suspect executables built on 10.9 which _don't_ use clangStdenv, but rather use the gcc 4.8.2 which Nix builds.  I'm seeing frequent and consistent general protection faults (EXC_I386_GPFLT) from several different executables built in my Nix store.

It's still possible these frequent GPT faults could be due to a faulty processor, so I'm waiting on delivery of a new desktop machine to do some comparison testing.
