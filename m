From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccl: add MacOS version
Date: Wed, 28 Feb 2018 10:02:32 +0000
Message-ID: <35981.c369189031@nixpkgs.nixlore.dev>
In-Reply-To: <35981@nixpkgs.nixlore.dev>
References: <35981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35981#issuecomment-369189031
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, you might want to know that there is `lib.optionalString`, so it is also sometimes possible to have a common list of commands (for example, replacements) concatenated (via `+`) with `optionalString`-guarded platform-specific commands.
