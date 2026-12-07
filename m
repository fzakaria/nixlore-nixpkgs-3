From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Mon, 07 Dec 2026 23:45:45 +0000
Message-ID: <20548.c7499829228@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-7499829228
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zsh now sources set-environment from zshenv for every shell, not only login shells (8e2e741ab5bd, 2023-02-20).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
