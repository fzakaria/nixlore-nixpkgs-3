From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Fri, 17 May 2024 11:27:43 +0000
Message-ID: <49765.c2117388189@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-2117388189
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kind of confused why we started using `hostPlatform/buildPlatform` names in NixOS whilst `nixpkgs` itself still uses `localSystem/crossSystem` as the names.   This really tripped me up.  Which we deprecated `system` but kept the `localSystem,crossSystem` names.
