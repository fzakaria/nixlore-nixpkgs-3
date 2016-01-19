From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 19:38:03 +0000
Message-ID: <12481.c172962111@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172962111
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `usrbinenv = null` option seems useful, even if other values are not. Nothing in NixOS uses /usr/bin/env and it can cause test builds to succeed when they would fail in a sandboxed environment.
