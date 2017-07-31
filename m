From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torbrowser: 7.0.2 -> 7.0.3
Date: Mon, 31 Jul 2017 06:50:47 +0000
Message-ID: <27781.c318983413@nixpkgs.nixlore.dev>
In-Reply-To: <27781@nixpkgs.nixlore.dev>
References: <27781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27781#issuecomment-318983413
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of disabling sandboxing for all users. Instead I think those who *do* experience problems should pass those prefs via `config.nix`.
