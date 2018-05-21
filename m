From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 21 May 2018 20:55:54 +0000
Message-ID: <40878.c390779885@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-390779885
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fish notifies various terminals [by itself](https://github.com/fish-shell/fish-shell/blob/e02e485cc6e712879d10fc99034543b7424567fb/share/functions/__fish_config_interactive.fish#L269).

More context: https://github.com/fish-shell/fish-shell/issues/906
