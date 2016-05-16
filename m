From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make Go packages work with nix-shell
Date: Mon, 16 May 2016 03:49:53 +0000
Message-ID: <15490.c219343138@nixpkgs.nixlore.dev>
In-Reply-To: <15490@nixpkgs.nixlore.dev>
References: <15490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15490#issuecomment-219343138
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source has to be in a particular directory hierarchy to satisfy Go. I'm constructing that hierarchy under a temporary directory. I'm not sure if there's a better way to do it - should it going into `/nix/store` somehow instead?
