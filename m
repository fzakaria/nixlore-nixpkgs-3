From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Mon, 25 Nov 2019 11:14:12 +0000
Message-ID: <73574.c558108941@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#issuecomment-558108941
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 can you elaborate on what you mean with `target sensitive`? With this PR GDB marks its own libgcc as a safe path. A binary that has a different libgcc needs an additional whitelisting - however we can not solve this here.
