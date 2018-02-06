From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Tue, 06 Feb 2018 10:12:11 +0000
Message-ID: <34558.c363374896@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-363374896
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sphinx takes data via doxygen, at least in projects I know about.

Right. That's still an option then.

@lukeadams could you look how to integrate this in the Nixpkgs manual? Doxygen supports docbook output. http://doxygen.nl/manual/config.html#cfg_generate_docbook

When we have that available, we could consider looking further than just `lib`, like also the `trivial-builders` and shell scripts like `makeWrapper`.
