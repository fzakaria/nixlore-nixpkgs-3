From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot: 2.5.2 -> 2.7.2
Date: Thu, 02 Nov 2017 14:11:21 +0000
Message-ID: <31087.c341433165@nixpkgs.nixlore.dev>
In-Reply-To: <31087@nixpkgs.nixlore.dev>
References: <31087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31087#issuecomment-341433165
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler There will be more dependencies downloaded anyway, if you use boot as shebang: https://github.com/boot-clj/boot/wiki/Scripts

So I am not sure, if that would be useful. We also don't know, which version of closure the user wants: https://github.com/boot-clj/boot/wiki/Configuring-Boot
