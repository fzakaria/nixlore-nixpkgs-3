From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey build problem
Date: Wed, 27 Nov 2013 08:12:17 +0000
Message-ID: <1279.c29366601@nixpkgs.nixlore.dev>
In-Reply-To: <1279@nixpkgs.nixlore.dev>
References: <1279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1279#issuecomment-29366601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little research myself andit looks like the library is not installed at all.
find / -name "pthread.so.*" did not give any output.
