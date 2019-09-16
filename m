From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Mon, 16 Sep 2019 20:03:17 +0000
Message-ID: <68882.c531935430@nixpkgs.nixlore.dev>
In-Reply-To: <68882@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#issuecomment-531935430
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming I removed the `ln` statements from https://github.com/NixOS/nixpkgs/commit/609446b42e60efc6871b6c344c86111fc847482d and it seems to work fine now.
Again, I'm not familiar with Lua ecosystem, so not sure what are the consequences of this.
