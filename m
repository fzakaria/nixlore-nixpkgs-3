From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: init at 2.1.9
Date: Wed, 28 Dec 2016 13:22:51 +0000
Message-ID: <21455.c269476358@nixpkgs.nixlore.dev>
In-Reply-To: <21455@nixpkgs.nixlore.dev>
References: <21455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21455#issuecomment-269476358
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to build on Gentoo+Nix:
```
rasen@ashmalko ~/nixpkgs> nix build natron
error: getting attributes of path ‘/home/rasen/nixpkgs/pkgs/applications/video/natron/config.pri’: No such file or directory
(use ‘--show-trace’ to show detailed location information)
```
