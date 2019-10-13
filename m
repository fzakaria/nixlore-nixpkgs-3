From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv.xml: wrapProgram buildInput requirement
Date: Sun, 13 Oct 2019 12:10:30 +0000
Message-ID: <71074.c541413135@nixpkgs.nixlore.dev>
In-Reply-To: <71074@nixpkgs.nixlore.dev>
References: <71074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71074#issuecomment-541413135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeWrapper` would be a `nativeBuildInput`.

But I think the paragraph before that
> The standard environment provides a number of useful functions

is already confusing - it'd suggest it should already be available.

@worldofpeace, WDTY?
