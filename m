From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel with rules_typescript does not work
Date: Tue, 24 Jul 2018 20:46:27 +0000
Message-ID: <43955.c407546331@nixpkgs.nixlore.dev>
In-Reply-To: <43955@nixpkgs.nixlore.dev>
References: <43955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43955#issuecomment-407546331
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The action that runs `tsc_wrapped_bin` probably needs to be patched to set `use_default_shell_env = True`.
