From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Sun, 17 Jun 2018 08:05:23 +0000
Message-ID: <41901.c397862154@nixpkgs.nixlore.dev>
In-Reply-To: <41901@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#issuecomment-397862154
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw it failed on `aarch64-linux`. I have no idea how to fix that, so I limited this package to `x86_64-linux` and `x86_64-darwin` and squashed again.

Can I call this?

@GrahamcOfBorg build sqlint
