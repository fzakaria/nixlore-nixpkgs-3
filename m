From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Fri, 17 Apr 2020 02:24:09 +0000
Message-ID: <65469.c615002010@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-615002010
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ported the Gentoo build script and added 3.80 with it here: https://github.com/chpatrick/nixpkgs/commit/b65d189e820d4cb8f02aa0ca23e87848b1c06deb

It builds for me but it seems to add some extra junk in $out/usr/..., which should be fixed. I haven't tried it with a printer. If we get it working it should be easy to port the other driver versions too.
