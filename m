From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: lua-5.3.5: 1 advisory
Date: Wed, 02 Oct 2019 09:32:27 +0000
Message-ID: <70111.c537415023@nixpkgs.nixlore.dev>
In-Reply-To: <70111@nixpkgs.nixlore.dev>
References: <70111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70111#issuecomment-537415023
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No upstream patch yet. Debian hasn't patched either, but Ubuntu is shipping http://lua.2524044.n2.nabble.com/attachment/7685575/0/CVE-2019-6706-use-after-free-lua_upvaluejoin.patch which hasn't been reviewed/merged by upstream as far as I can tell.
