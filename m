From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi service does not include systemd_logger
Date: Fri, 07 Dec 2018 14:59:16 +0000
Message-ID: <51596.c445258117@nixpkgs.nixlore.dev>
In-Reply-To: <51596@nixpkgs.nixlore.dev>
References: <51596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51596#issuecomment-445258117
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it doens't look like basePlugins is actually used anywhere

It's not immediately obvious, but `basePlugins` should be substituted into nixos.ini at 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/uwsgi/default.nix#L78
