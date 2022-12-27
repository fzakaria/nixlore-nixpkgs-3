From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Tue, 27 Dec 2022 22:10:32 +0000
Message-ID: <78449.c1366205520@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-1366205520
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OTOH we do have a buildBazelPackage so that might be worth just giving a try if someone wants to, but I'm not going to try in a hurry.

Last time I tried, that route didn't quite work, unfortunately. I cannot say whether the situation has changed.
I remember trying with recursive Nix, too, but to no avail. Then again, recursive Nix is an experimental feature, so the outcome was expected. Again, I don't know if any advances have happened in the meantime. But for sure, I can remember someone from the lead contributors saying that one of the principal use-cases for such functionality was, indeed, the ability to support complex Bazel builds.

I still cannot understand why the ankitects chose to rebase their work on a Bazel system. Everything is so much more complicated...
