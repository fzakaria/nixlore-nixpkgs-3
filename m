From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Progress doesn't work on nixos
Date: Mon, 13 Jan 2020 13:31:45 +0000
Message-ID: <77609.c573664488@nixpkgs.nixlore.dev>
In-Reply-To: <77609@nixpkgs.nixlore.dev>
References: <77609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77609#issuecomment-573664488
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope running

`progress -M -d` in one tmux tab and `dd if=/dev/urandom of=file.txt bs=1048576 count=1000` yields nothing with root and without.

Same if it's a background task in the same session.
