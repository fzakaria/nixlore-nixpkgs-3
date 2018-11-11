From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper should use runtimeShell, not $SHELL, for cross-compilation
Date: Sun, 11 Nov 2018 18:28:46 +0000
Message-ID: <50244.c437692890@nixpkgs.nixlore.dev>
In-Reply-To: <50244@nixpkgs.nixlore.dev>
References: <50244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50244#issuecomment-437692890
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems too vague to be true: wrappers may be executed in the build context too. No?
