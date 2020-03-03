From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satallax: fix build with GCC 9
Date: Tue, 03 Mar 2020 13:53:29 +0000
Message-ID: <81588.r367994488@nixpkgs.nixlore.dev>
In-Reply-To: <81588@nixpkgs.nixlore.dev>
References: <81588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81588#pullrequestreview-367994488
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With `NIX_CFLAGS_COMPILE = "-fpermissive";` it builds with GCC9 as well ;)
