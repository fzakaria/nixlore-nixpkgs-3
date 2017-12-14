From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails compiling clang/llvm
Date: Thu, 14 Dec 2017 14:35:21 +0000
Message-ID: <32656.c351727739@nixpkgs.nixlore.dev>
In-Reply-To: <32656@nixpkgs.nixlore.dev>
References: <32656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32656#issuecomment-351727739
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this kind of python error usually happens because there is some `éè`  character appearing in a process output line, in this case I suppose in the commands in ` f.write('{ ' + '; } &&\n{ '.join(commands) + '; }')`. I will try to compile with en_US locale. Thanks for trying.
