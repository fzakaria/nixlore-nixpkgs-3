From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 13:38:42 +0000
Message-ID: <45432.c415034737@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-415034737
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested commit: https://github.com/dtzWill/nixpkgs/commit/f05ce5d744440cc56cff011924843cc3c173c878

Otherwise our fmtutil invocation doesn't do anything (compare to TL2017 behavior on NixOS).

------------



> I'm having some issues compiling texlive.bin, though. Are you building with the sandboxes?

I saw this as well, but when I went to debug it with some prints/changes it went away and now I can't reproduce :(.
EDIT: I mean the lua.h errors, I believe building teckit or so.
