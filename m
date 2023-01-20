From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Fri, 20 Jan 2023 12:55:10 +0000
Message-ID: <84330.c1398339438@nixpkgs.nixlore.dev>
In-Reply-To: <84330@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#issuecomment-1398339438
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g I was down the same adventure as you yesterday. I've successfully managed to make xonsh my login shell in TTY, but SDDM->KDE fails.

I also had to configure wrap xonsh in a shell script to set XDG_CONFIG_HOME set before launching it, else it'd fail finding RC files.

Are you still running xonsh as your login shell?
