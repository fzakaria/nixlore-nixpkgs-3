From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix pam_kwallet5 integration
Date: Thu, 24 Aug 2017 14:22:37 +0000
Message-ID: <28470.c324650007@nixpkgs.nixlore.dev>
In-Reply-To: <28470@nixpkgs.nixlore.dev>
References: <28470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28470#issuecomment-324650007
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixpkgs/manual/#idm140737318570400
> By convention, the first output should contain the executable programs provided by the package as that output is used by Nix in string conversions, allowing references to binaries like ${pkgs.perl}/bin/perl to always work.
