From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create vscodium-with-extensions
Date: Sun, 21 Jan 2024 23:56:28 +0000
Message-ID: <70624.c1902810514@nixpkgs.nixlore.dev>
In-Reply-To: <70624@nixpkgs.nixlore.dev>
References: <70624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70624#issuecomment-1902810514
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a pretty strict `allowUnfreePredicate` that does not include vscode, and `vscode-with-extensions.override { vscode = vscodium; }` works just fine for me, without complaints about non-free.
