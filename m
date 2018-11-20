From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not change current directory
Date: Tue, 20 Nov 2018 08:19:09 +0000
Message-ID: <50778.c440183308@nixpkgs.nixlore.dev>
In-Reply-To: <50778@nixpkgs.nixlore.dev>
References: <50778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50778#issuecomment-440183308
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. I've expected to get building environment with working directory, and built dependencies. @orivej maybe I need `nix-debug-shell`. Is it behaves like this?
