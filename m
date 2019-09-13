From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: disable LuaJIT support on aarch64 [ZHF 19.93]
Date: Fri, 13 Sep 2019 12:34:46 +0000
Message-ID: <68653.c531219664@nixpkgs.nixlore.dev>
In-Reply-To: <68653@nixpkgs.nixlore.dev>
References: <68653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68653#issuecomment-531219664
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory luajit can be enabled for i686 as well, but I surprising, if someone use rspamd in production on i686
