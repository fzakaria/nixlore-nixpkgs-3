From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-cli: enable dbus functionality
Date: Thu, 07 Nov 2019 16:31:17 +0000
Message-ID: <72829.c551157409@nixpkgs.nixlore.dev>
In-Reply-To: <72829@nixpkgs.nixlore.dev>
References: <72829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72829#issuecomment-551157409
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't think I'd need to fix the breakage for darwin, as

- we don't know wether anyone on darwin actually uses this
- I don't have the tools to test wether this actually builds on darwin.

But as this one is cheap I added some extra logic that hopefully enables the darwin package to still build.
