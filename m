From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Fri, 30 Jun 2017 09:37:17 +0000
Message-ID: <26951.c312223060@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-312223060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limiting the character set in nix store creates a less hostile environment for shell scripts and also for third-party build systems and package manager, where we do not have control over. I consider this a safety feature to cope with fundamental design flaws of shell scripting languages.
