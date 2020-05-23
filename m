From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add update script
Date: Sat, 23 May 2020 10:04:02 +0000
Message-ID: <80979.c633018737@nixpkgs.nixlore.dev>
In-Reply-To: <80979@nixpkgs.nixlore.dev>
References: <80979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80979#issuecomment-633018737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make it auto-update

This won't happen automatically, see https://discourse.nixos.org/t/questions-regarding-passthru-updatescript/7315 .

If you are still interested in this, you should also read https://nixos.org/nixpkgs/manual/#var-passthru-updateScript .

> Having some kindof wrapper / wrapper function would be cool.

Use a `nix-shell` shebang, as demonstrated in the example of the manual.
