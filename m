From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Mon, 10 Apr 2017 21:28:23 +0000
Message-ID: <24707.c293084432@nixpkgs.nixlore.dev>
In-Reply-To: <24707@nixpkgs.nixlore.dev>
References: <24707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707#issuecomment-293084432
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option by @ben0x539 (`environment.etc.nixos-orig.source = ./. ;`) seems like a more robust way to handle this. Maybe it's an idea to make `system.copySystemConfiguration = true;` into an alias thereof?
