From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Wed, 02 Oct 2019 08:55:57 +0000
Message-ID: <58056.c537401592@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-537401592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> zlib is actually not using autotools at all, but a custom shell script that emulates autotools in some ways. To get around this, don't put the value in "configureFlags", but instead just set it in the environment. I believe autotools picks it up as well.

I also remember environment variables to work.
