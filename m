From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] init: create /dev/root in stage 2 too
Date: Tue, 13 Mar 2018 13:13:28 +0000
Message-ID: <33067.c372660466@nixpkgs.nixlore.dev>
In-Reply-To: <33067@nixpkgs.nixlore.dev>
References: <33067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33067#issuecomment-372660466
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems too peculiar a problem to justify the change, I'll try to work around it with boot.postCommands or fix it via a nixops patch instead.
