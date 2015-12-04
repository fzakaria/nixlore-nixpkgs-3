From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Getting rid of mkOption in NixOS window manager modules
Date: Fri, 04 Dec 2015 14:30:53 +0000
Message-ID: <11450.c161980640@nixpkgs.nixlore.dev>
In-Reply-To: <11450@nixpkgs.nixlore.dev>
References: <11450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11450#issuecomment-161980640
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 6d8bb1f6294aa715662011c27c0b4a149014a559 I get the following error caused by this merge:

```
error: syntax error, unexpected $end, expecting ';', at /home/moritz/dev/nixpkgs/nixos/modules/services/x11/window-managers/fluxbox.nix:24:2
(use ‘--show-trace’ to show detailed location information)
```
