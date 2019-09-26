From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotta-cli: init at 0.6.18626
Date: Thu, 26 Sep 2019 10:29:06 +0000
Message-ID: <69326.c535442430@nixpkgs.nixlore.dev>
In-Reply-To: <69326@nixpkgs.nixlore.dev>
References: <69326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69326#issuecomment-535442430
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jotta-cli ships with completion, something like `jotta-cli completion > $out/share/bash-completion/completions/jotta-cli.bash` in the fixup phase should do.

Otherwise LGTM :)
