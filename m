From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: init at 2.12.0
Date: Thu, 09 Jun 2016 23:59:28 +0000
Message-ID: <16095.c225061038@nixpkgs.nixlore.dev>
In-Reply-To: <16095@nixpkgs.nixlore.dev>
References: <16095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16095#issuecomment-225061038
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christopher-l if you're building with `nix.useChroot/useSandbox`, that should be enough. To clarify: from a packaging perspective, sandbox builds are useful because they help identify implicit assumptions about the build environment (aka impurities).
