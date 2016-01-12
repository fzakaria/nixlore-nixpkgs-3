From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Tue, 12 Jan 2016 19:14:22 +0000
Message-ID: <11817.c171020190@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-171020190
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Complete shot in the dark here, but do the libXinerama "file not found" lines in my strace at http://hastebin.com/qokomanaro.vhdl mean that libXinerama needs to be added to xlibs-wrapper?

`glxinfo` has few dependencies except `xlibsWrapper`.
