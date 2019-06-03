From: "dropwhile" <dropwhile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Mon, 03 Jun 2019 00:03:48 +0000
Message-ID: <47302.c498076627@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-498076627
X-GitHub-Login: dropwhile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Calvin-L On macos, I was able to install ack with `nix-env -i -A nixpkgs.ack`.
`nix-env -i ack` also did not work for me.

Got the same error though due to shebang line length
