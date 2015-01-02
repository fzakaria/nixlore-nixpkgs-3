From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: give output a nicer name
Date: Fri, 02 Jan 2015 11:54:41 +0000
Message-ID: <5521.c68522048@nixpkgs.nixlore.dev>
In-Reply-To: <5521@nixpkgs.nixlore.dev>
References: <5521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5521#issuecomment-68522048
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it important to have a "nice" name of fetchgit output? It's typically only used as input to other derivations, so not something that end users see.

I'd say that it makes debugging less annoying when you look at an issue
created by interaction between updates of two or more upstream repos.

I have no opinion on whether this use case is worth the change.
