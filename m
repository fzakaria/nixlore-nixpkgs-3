From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newgrp in nix-shell gives "setgid: Operation not permitted"
Date: Wed, 09 Nov 2016 22:49:14 +0000
Message-ID: <20262.c259549386@nixpkgs.nixlore.dev>
In-Reply-To: <20262@nixpkgs.nixlore.dev>
References: <20262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20262#issuecomment-259549386
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate, because `newgrp` seems like a good way to change a user's primary group temporarily, so the files and folders they create have the correct group.
