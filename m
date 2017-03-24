From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 13.12 -> 16.01
Date: Fri, 24 Mar 2017 17:21:53 +0000
Message-ID: <24074.c289087249@nixpkgs.nixlore.dev>
In-Reply-To: <24074@nixpkgs.nixlore.dev>
References: <24074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24074#issuecomment-289087249
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Beware in general, as e.g. some packages link against `${libtool.lib}/lib/libltld.so`.

I really hope they don't do it in a complicated static way (there is no
run-time dependency, at least)
