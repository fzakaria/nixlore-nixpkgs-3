From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb and gdb need to be signed on darwin
Date: Thu, 18 May 2017 23:06:08 +0000
Message-ID: <18420.c302565190@nixpkgs.nixlore.dev>
In-Reply-To: <18420@nixpkgs.nixlore.dev>
References: <18420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18420#issuecomment-302565190
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Is it possible to have Nixpkgs optionally automatically sign certain binaries with a certificate? The source for code sign is available:

https://opensource.apple.com/source/security_systemkeychain/security_systemkeychain-39457/src/

We could add this as an option in the stdenv. This would make thing non reproducible though. Maybe it's not such a good idea.
