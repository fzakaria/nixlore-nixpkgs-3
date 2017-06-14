From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Wed, 14 Jun 2017 19:20:17 +0000
Message-ID: <26546.c308531918@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308531918
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, you can't really close the source of perl programms, can you?

Licenses are not really about closing sources. You can publish your source publicly still forbid anyone to use it; on the other hand, you can do open source license with closed code: you only need to provide source code when you sell the software.

To the topic... the PR looks good superficially, though indentation level is 4 spaces when most of nixpks use 2.

For systemd module, check out [nixos/modules/services](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services) directory—it has plenty of examples. You should grasp the pattern quickly.
