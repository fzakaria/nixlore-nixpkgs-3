From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Thu, 28 Nov 2019 21:49:18 +0000
Message-ID: <73574.c559608463@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#issuecomment-559608463
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 28-11-2019 09:09, John Ericson wrote:
>Is the intent that you are whitlisiting the libgcc that built gdb, or the libgcc that's probably used in the executable being debugged?
The latter, but in my use-case it has always been the same libgcc that
built gdb. I haven't considered version mismatch between gdb and
executable before; thanks for pointing that out.
