From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepim requires gnupg at runtime
Date: Mon, 04 Apr 2016 07:23:42 +0000
Message-ID: <5709.c205171434@nixpkgs.nixlore.dev>
In-Reply-To: <5709@nixpkgs.nixlore.dev>
References: <5709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5709#issuecomment-205171434
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as the program can run without gnupg, it's an optional dependency. That KMail crashes upon use of an optional feature because of a missing binary, is an upstream bug.

All the distributions I've looked at treat gnupg as an optional/recommended dependency, I see no reason why nixpkgs should be different.

Does installing gnupg into the environment fix the problem? If it does, there's nothing more to be done here.
