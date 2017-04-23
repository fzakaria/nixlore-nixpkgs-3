From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Sun, 23 Apr 2017 09:08:42 +0000
Message-ID: <25143.c296429674@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296429674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `lib.escapeShellArg` to escape this in `modules/programs/bash/bash.nix` and `modules/programs/zsh/zsh.nix`
