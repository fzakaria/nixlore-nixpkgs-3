From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectl autocompletion does not work with ohMyZsh
Date: Mon, 07 Dec 2026 17:45:21 +0000
Message-ID: <78424.c7490858791@nixpkgs.nixlore.dev>
In-Reply-To: <78424@nixpkgs.nixlore.dev>
References: <78424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78424#issuecomment-7490858791
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked on current master: with programs.zsh.ohMyZsh.enable and kubectl in systemPackages, sourcing the generated /etc/zshenv and /etc/zshrc registers the kubectl completion (_comps[kubectl]=_kubectl) after oh-my-zsh init. It could not be reproduced in 2020 either.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
