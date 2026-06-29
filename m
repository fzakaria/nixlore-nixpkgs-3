From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions are checked even when their use is wrapped in `mkIf false`
Date: Mon, 29 Jun 2026 22:31:33 +0000
Message-ID: <26187.c4837820440@nixpkgs.nixlore.dev>
In-Reply-To: <26187@nixpkgs.nixlore.dev>
References: <26187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26187#issuecomment-4837820440
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also seems to affect config definitions for option declarations that arent declared. even if those definitions are `mkIf false` gated they will still cause the eval to error complaining that the option isn't declared anywhere
