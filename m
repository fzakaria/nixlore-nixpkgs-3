From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.wrappers: broken on armv7l-linux (-static-pie produces dynamic binary)
Date: Sat, 26 Dec 2026 18:23:39 +0000
Message-ID: <606625.c8100119705@nixpkgs.nixlore.dev>
In-Reply-To: <606625@nixpkgs.nixlore.dev>
References: <606625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606625#issuecomment-8100119705
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too experience this! Here's a fix:

- https://github.com/NixOS/nixpkgs/pull/607723
