From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build libgcrypt on osx 10.12 (probably others) due to -O2 passed in via libtool
Date: Fri, 04 Aug 2017 06:31:10 +0000
Message-ID: <27906.c320167966@nixpkgs.nixlore.dev>
In-Reply-To: <27906@nixpkgs.nixlore.dev>
References: <27906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27906#issuecomment-320167966
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mitchty the way I read the error it's due to clang not understanding the pragma, i.e., it would work if you had used gcc.
