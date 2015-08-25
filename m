From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.lib.inNixShell giving false positives
Date: Tue, 25 Aug 2015 11:10:43 +0000
Message-ID: <9438.c134556252@nixpkgs.nixlore.dev>
In-Reply-To: <9438@nixpkgs.nixlore.dev>
References: <9438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9438#issuecomment-134556252
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to clear `$IN_NIX_SHELL`.
