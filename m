From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.1.13 -> 1.1.15
Date: Mon, 30 Mar 2020 17:27:46 +0000
Message-ID: <83064.c606135000@nixpkgs.nixlore.dev>
In-Reply-To: <83064@nixpkgs.nixlore.dev>
References: <83064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83064#issuecomment-606135000
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pulseeffects` is a reverse dependency of `lsp-plugins`, so `nixpkgs-review` recompiled it and tested it with 1.1.15 to make sure it was still good to go.
