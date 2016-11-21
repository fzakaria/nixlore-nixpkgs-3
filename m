From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Mon, 21 Nov 2016 20:08:40 +0000
Message-ID: <20548.c262052263@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-262052263
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 this resolves the problem for me! What do you think of maybe mentioning this in the `configuration.nix` man-page? I used the 'Example' from `environment.shells` thinking that's all I needed for zsh.

Anyway it'd be good for @ToxicFrog to report if that resolves the reported problem as well :).
