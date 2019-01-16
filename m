From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Darwin GSettings support
Date: Wed, 16 Jan 2019 03:52:03 +0000
Message-ID: <54007.c454642606@nixpkgs.nixlore.dev>
In-Reply-To: <54007@nixpkgs.nixlore.dev>
References: <54007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54007#issuecomment-454642606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, meson does not detect Darwin and passes `-Wl,-O1` to the compiler:

https://github.com/mesonbuild/meson/blob/bbcf80d7348135e0590622a7b85c30429f005c07/mesonbuild/compilers/compilers.py#L1479
