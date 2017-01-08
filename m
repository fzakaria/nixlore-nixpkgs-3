From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sun, 08 Jan 2017 13:29:52 +0000
Message-ID: <21667.c271151244@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271151244
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also argue that executables belong in bin and libraries in lib and if that's not the case, that's a packaging bug.

Unless I rebuild the entire repo I obviously cannot be sure, but isn't getting xfce running enough to show that it works? And we save quite some space (10% for the binaries in my limited testing).
