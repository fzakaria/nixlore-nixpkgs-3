From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package breaks nix-shell
Date: Thu, 09 Jun 2016 12:23:43 +0000
Message-ID: <14137.c224878848@nixpkgs.nixlore.dev>
In-Reply-To: <14137@nixpkgs.nixlore.dev>
References: <14137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14137#issuecomment-224878848
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan if I understood @bjornfor's comment, you'd simply do `mkdir -p $out && cp jenkins.war $out/`. EDIT: what `someDirectory` should be depends on what `jenkins.war` is ..., if it's a binary you'd expect to show up in your path upon installing it into your environment, you'd use `$out/bin`, for example.
