From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml compiler suite executables fail to load unix.cma
Date: Wed, 07 Oct 2015 19:09:50 +0000
Message-ID: <10265.c146298024@nixpkgs.nixlore.dev>
In-Reply-To: <10265@nixpkgs.nixlore.dev>
References: <10265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10265#issuecomment-146298024
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, figured it out, my bad, I had a leftover configuration file that set `CAML_LD_LIBRARY_PATH` to the nonsense value.

Sorry for the noise!
Thanks @gridaphobe for helping me out! :)
