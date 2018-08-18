From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Sat, 18 Aug 2018 14:50:34 +0000
Message-ID: <44720.c414063156@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-414063156
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would call it `/etc/set-environment`, mainly for continuity with the old name, and since it's a script.

> removing `system.build.setEnvironment`

Well, but having those files depend on each other and not on `/etc` has its merits. I wonder what @vcunat thinks about this (I vaguely remember you commented on something similar).
