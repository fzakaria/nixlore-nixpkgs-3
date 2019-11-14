From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Thu, 14 Nov 2019 03:53:53 +0000
Message-ID: <72057.c553713108@nixpkgs.nixlore.dev>
In-Reply-To: <72057@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#issuecomment-553713108
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised in https://github.com/NixOS/nixpkgs/pull/73376#issuecomment-553712992 this change added an `elogind` dependency on Darwin, which doesn't make sense.

We should `if` that out.
