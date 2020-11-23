From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssb-patchwork crashes when trying to change profile picture
Date: Mon, 23 Nov 2020 15:06:48 +0000
Message-ID: <76743.c732219751@nixpkgs.nixlore.dev>
In-Reply-To: <76743@nixpkgs.nixlore.dev>
References: <76743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76743#issuecomment-732219751
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkf, let's keep the conversation in a single issue.

> @NinjaTrappeur The way I obtained the error message was by launching it from a terminal. It clearly doesn't do that for me. I use awesomewm and xterm.

:( That's to be expected, this workaround probably depends on some impurities coming from my host system.

Maybe https://github.com/NixOS/nixpkgs/pull/83410 could fix your issue?
