From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Tue, 22 Oct 2019 18:02:12 +0000
Message-ID: <68353.c545083002@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-545083002
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alyssa Ross <notifications@github.com> writes:

> I think manual intervention is probably okay, as long as its well
> documented. It does feel like it would detract somewhat from NixOS’s
> value proposition of “write all your configuration in
> configuration.nix” if a bunch of commands are needed to set up initial
> state as well, though.

To phrase this another way, what's the difference between a package
creating its initial state on startup itself, and us doing it?  What
makes one okay and not the other?
