From: "Sicaine" <Sicaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nzbget can not load shared library libz.so.1
Date: Mon, 02 May 2016 18:05:54 +0000
Message-ID: <15169.c216313014@nixpkgs.nixlore.dev>
In-Reply-To: <15169@nixpkgs.nixlore.dev>
References: <15169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15169#issuecomment-216313014
X-GitHub-Login: Sicaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to add zlib twice? when you use ldd, you will see that there is zlib twice.
