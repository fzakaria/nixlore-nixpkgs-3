From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs: some speech-related things
Date: Thu, 15 Mar 2018 08:28:23 +0000
Message-ID: <37068.c373297959@nixpkgs.nixlore.dev>
In-Reply-To: <37068@nixpkgs.nixlore.dev>
References: <37068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37068#issuecomment-373297959
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I'm not sure doCheck is true by default, maybe that's  an SLNOS-ism?
> (I rather like it, though! :+1:)

Ouch. You are right. It's `false` by default in `stdenv.mkDerivation`, but it is `true` by default in Python's `buildPythonPackage` (so it's Python-ism, not SLNOS-ism). I reset the branch back. Thanks.
