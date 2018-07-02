From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Mon, 02 Jul 2018 19:30:50 +0000
Message-ID: <35334.c401909588@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-401909588
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would [node2nix](https://github.com/svanderburg/node2nix) not work here? Patchwork provides a `package-lock.json` upstream that could probably be used instead of a `yarn.lock` downstream.
