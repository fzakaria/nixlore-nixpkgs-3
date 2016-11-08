From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Tue, 08 Nov 2016 21:36:38 +0000
Message-ID: <16286.c259267256@nixpkgs.nixlore.dev>
In-Reply-To: <16286@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#issuecomment-259267256
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried xcbuild and it seems to depend on xcode in runtime. I couldn't build pinentry-mac with just that. The PR seems to have much effort put into working around these things, haven't tried it yet, though.

I also vaguely remember there was a talk at nixcon about xcode projects and how their syntax is similar to nix expressions. I wonder if that is still kicking.
