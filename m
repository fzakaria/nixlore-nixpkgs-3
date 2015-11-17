From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Tue, 17 Nov 2015 15:27:42 +0000
Message-ID: <10820.c157403204@nixpkgs.nixlore.dev>
In-Reply-To: <10820@nixpkgs.nixlore.dev>
References: <10820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10820#issuecomment-157403204
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the builder.sh in 96648a8526e8e9a8dc7d56a1572cea717ec20403 (currently in `staging` branch), can you rebase your work on top of that?
