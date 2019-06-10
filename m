From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add size attribute for swap *files*
Date: Mon, 10 Jun 2019 20:12:05 +0000
Message-ID: <62963.c500576251@nixpkgs.nixlore.dev>
In-Reply-To: <62963@nixpkgs.nixlore.dev>
References: <62963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62963#issuecomment-500576251
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option is to not output anything for swap files, since they
can be handled completely declaratively in configuration.nix.

I think I actually would prefer this option. Any comments?
