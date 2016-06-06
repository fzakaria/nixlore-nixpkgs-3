From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Mon, 06 Jun 2016 07:07:21 +0000
Message-ID: <16018.c223883283@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-223883283
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please provide more details about which checkout this is, what arch, etc. The only salient part of the output, the rest being noise as far as I can tell, appears to be

> ld: warning: ld: warning: ignoring file /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/crt1.10.6.o, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/crt1.10.6.oignoring file /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libSystem.dylib, file was built for x86_64 which is not the architecture being linked (i386): /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libSystem.dylib
> Undefined symbols for architecture i386:
> [...]
> ld: symbol(s) not found for architecture i386
