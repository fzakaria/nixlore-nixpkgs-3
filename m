From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] vscode-extensions.ms-python.python: 2019.6.24221 -> 2019.8.29288
Date: Fri, 16 Aug 2019 10:47:04 +0000
Message-ID: <66501.c521968774@nixpkgs.nixlore.dev>
In-Reply-To: <66501@nixpkgs.nixlore.dev>
References: <66501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66501#issuecomment-521968774
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got to making it build: https://github.com/NixOS/nixpkgs/commit/955c143a88c6ea65ece7850d575b02a292505575

I'm still unable to prefetch PLS binary (I know about manual way, but the situation is still disturbing).

However when installing this extension into `~/.vscode/extensions/ms-python.python`, it isn't recognized by vscode... Not sure why
