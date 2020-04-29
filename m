From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Wed, 29 Apr 2020 17:01:32 +0000
Message-ID: <85930.c621339696@nixpkgs.nixlore.dev>
In-Reply-To: <85930@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#issuecomment-621339696
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sweet. After we land this a separate PR can replace the server used in `vscode-extensions` with this one.

Sadly `nixpkgs-review pr 85930` doesn't work for me locally because I use a different Nix root from `/nix` and it doesn't like that, but glad you two were able to build.
