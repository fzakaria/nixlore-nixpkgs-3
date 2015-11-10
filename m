From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgstats: don't build on darwin
Date: Tue, 10 Nov 2015 23:20:14 +0000
Message-ID: <10943.c155599500@nixpkgs.nixlore.dev>
In-Reply-To: <10943@nixpkgs.nixlore.dev>
References: <10943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10943#issuecomment-155599500
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it just needs to be told to use `libc++` instead of `libstdc++` on Darwin.
