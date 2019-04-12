From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminator: fix missing gobject bindings
Date: Fri, 12 Apr 2019 18:36:52 +0000
Message-ID: <58447.c482679766@nixpkgs.nixlore.dev>
In-Reply-To: <58447@nixpkgs.nixlore.dev>
References: <58447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58447#issuecomment-482679766
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pirboazo So that makes sense that you found this pr then.

I've backported this to 19.03 386a21d37023750b7e2221e64543a772a4f86d74.
Note there may be more programs that are effected by https://github.com/NixOS/nixpkgs/issues/56943.
