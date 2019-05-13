From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 13 May 2019 08:42:17 +0000
Message-ID: <40878.c491730881@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-491730881
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling to find a way to represent that configuration snippet as a nixos option that can be generalized to just mean `bash` or `zsh` support for vte terminals.

For example it could be `programs.vte.enableBashIntegration` but vte isn't a program.
