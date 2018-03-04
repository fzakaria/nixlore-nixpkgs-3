From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.shellAliases not honored for `ls`
Date: Sun, 04 Mar 2018 14:40:38 +0000
Message-ID: <36282.c370234253@nixpkgs.nixlore.dev>
In-Reply-To: <36282@nixpkgs.nixlore.dev>
References: <36282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36282#issuecomment-370234253
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? I have the following working as expected on nixos-17.09 and nixos-unstable with bash and zsh.

```config.environment.shellAliases = { ls = "ls --color=tty -F" };```
