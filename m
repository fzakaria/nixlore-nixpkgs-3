From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add jedi-vim plugin
Date: Sun, 04 Nov 2018 12:19:05 +0000
Message-ID: <49589.r171360263@nixpkgs.nixlore.dev>
In-Reply-To: <49589@nixpkgs.nixlore.dev>
References: <49589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49589#pullrequestreview-171360263
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix repl` and
```
:b (pkgs.neovim.override { withPython = true; configure.packages.myVimBundle.start = [ pkgs.vimPlugins.jedi-vim ]; })
```

Autocompletion just worked fine for me. :+1:

Reviewed-by: andir <andir@users.noreply.github.com>
