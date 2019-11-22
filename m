From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for INI generator
Date: Fri, 22 Nov 2019 11:31:30 +0000
Message-ID: <73872.c557498017@nixpkgs.nixlore.dev>
In-Reply-To: <73872@nixpkgs.nixlore.dev>
References: <73872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73872#issuecomment-557498017
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your description says you use `toINI` for `extraConfig`... if that were the case can't you just drop the `extraConfig` option?

Are you sure you want to set the value of `config` in the `default`?
