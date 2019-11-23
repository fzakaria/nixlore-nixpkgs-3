From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] lua-5.3: add patch for CVE-2019-6706
Date: Sat, 23 Nov 2019 17:51:36 +0000
Message-ID: <73978.c557818783@nixpkgs.nixlore.dev>
In-Reply-To: <73978@nixpkgs.nixlore.dev>
References: <73978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73978#issuecomment-557818783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we `fetchpatch` https://gitlab.alpinelinux.org/alpine/aports/raw/7ad58d2fec12ba6086e2774460d4bfe9e91471a9/main/lua5.3/CVE-2019-6706-use-after-free-lua_upvaluejoin.patch instead?
