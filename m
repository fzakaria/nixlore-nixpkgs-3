From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: disable LuaJIT support on aarch64 [ZHF 19.93]
Date: Sun, 15 Sep 2019 09:47:42 +0000
Message-ID: <68653.c531551108@nixpkgs.nixlore.dev>
In-Reply-To: <68653@nixpkgs.nixlore.dev>
References: <68653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68653#issuecomment-531551108
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there are various workarounds to make LuaJIT work compatibly on aarch64, if you're really interested in that, but I believe there's apparently no standard/"clearly best" (in all cases) approach yet.
