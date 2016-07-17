From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC bootstrapping broken by ncurses update
Date: Sun, 17 Jul 2016 08:00:08 +0000
Message-ID: <17008.c233170372@nixpkgs.nixlore.dev>
In-Reply-To: <17008@nixpkgs.nixlore.dev>
References: <17008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17008#issuecomment-233170372
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. I relied on the update being API-compatible, but the first bootstraping steps don't recompile...
