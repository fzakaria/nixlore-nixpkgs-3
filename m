From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh option 'interactiveShellInit' not respecting set value
Date: Mon, 17 Apr 2017 12:14:49 +0000
Message-ID: <24963.c294473744@nixpkgs.nixlore.dev>
In-Reply-To: <24963@nixpkgs.nixlore.dev>
References: <24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24963#issuecomment-294473744
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `nixos-option programs.zsh.interactiveShellInit` to see (at the bottom of its output) where the value of the option comes from, which might be helpful.
