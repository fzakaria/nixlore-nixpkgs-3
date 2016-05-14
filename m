From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Linux API headers to those of the default NixOS kernel
Date: Sat, 14 May 2016 11:06:28 +0000
Message-ID: <15449.c219214454@nixpkgs.nixlore.dev>
In-Reply-To: <15449@nixpkgs.nixlore.dev>
References: <15449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15449#issuecomment-219214454
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat my understanding is that what matters is whether the running kernel supports those APIs that the program actually uses.
EDIT: so, yes, run-time crashes are possible. See https://www.kernel.org/doc/Documentation/kbuild/headers_install.txt
