From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 14:26:00 +0000
Message-ID: <71300.c559108998@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559108998
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nvim` from `alacritty` installed via `environment.systemPackages`, running the command `:echo &term` returns `builtin_ansi`. (Please keep in mind that the environment variable `TERM` is set to `alacritty`.

When running `nvim` from `alacritty` installed via `nix-env`, running the command `:echo &term` returns `alacritty`.
