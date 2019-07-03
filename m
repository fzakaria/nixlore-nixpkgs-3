From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix mysql test after #63862
Date: Wed, 03 Jul 2019 00:54:32 +0000
Message-ID: <64199.c507896491@nixpkgs.nixlore.dev>
In-Reply-To: <64199@nixpkgs.nixlore.dev>
References: <64199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64199#issuecomment-507896491
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I just copied writeShellScriptBin.
(I'm no bash guru, and though maybe nice, `-e` sounds like it would be pretty hardcore for an arbitrary script?
Edit: I'm not in the deciding position, but if reasonable I wouldn't be against http://redsymbol.net/articles/unofficial-bash-strict-mode/ by default.
Edit2: https://mywiki.wooledge.org/BashFAQ/105 has been brought to my attention.)
