From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package breaks nix-shell
Date: Fri, 15 Jul 2016 12:41:21 +0000
Message-ID: <14137.c232941175@nixpkgs.nixlore.dev>
In-Reply-To: <14137@nixpkgs.nixlore.dev>
References: <14137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14137#issuecomment-232941175
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A .war file is apparently a .jar file. And .jar files appear mostly in `$out/lib/` or `$out/lib/<pkg>/` in nixpkgs.
