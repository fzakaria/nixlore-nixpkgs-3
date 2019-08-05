From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: fix requireSignedBinaryCaches with Nix 1.11
Date: Mon, 05 Aug 2019 12:28:57 +0000
Message-ID: <36402.c518214038@nixpkgs.nixlore.dev>
In-Reply-To: <36402@nixpkgs.nixlore.dev>
References: <36402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36402#issuecomment-518214038
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fix is still valid, but I'm not sure how much we still care about Nix 1.11. Although, in that case we should probably remove all that `< Nix 2.0` conditional code.
I don't think it's worth it to backport to 17.09 anymore.
