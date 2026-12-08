From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Tue, 08 Dec 2026 03:51:48 +0000
Message-ID: <86713.c7505222583@nixpkgs.nixlore.dev>
In-Reply-To: <86713@nixpkgs.nixlore.dev>
References: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713#issuecomment-7505222583
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cause was the penultimate fontconfig configuration, which is no longer used; the emoji default font is covered by nixos/tests/fontconfig-default-fonts.nix.
> 
> Closing; feel free to reopen if this still happens on a current release.
> 
> Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.

Did a human actually test the issue? Including using the examples provided in this thread? The thread already mentions `penultimate` is not the issue, and the mentioned `nixos/tests/fontconfig-default-fonts.nix` does not cover the issue mentioned here. This sounds like an LLM spreading misinformation.
