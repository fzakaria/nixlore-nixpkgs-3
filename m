From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.libapreq2 does not install perl module
Date: Fri, 19 Apr 2019 00:37:30 +0000
Message-ID: <59773.c484732464@nixpkgs.nixlore.dev>
In-Reply-To: <59773@nixpkgs.nixlore.dev>
References: <59773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59773#issuecomment-484732464
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libapreq2` is made up of a c library, a perl module, and an apache module. In nixpkgs `libapreq2` does not include the perl or apache modules.

Proposed fix to `libapreq2` in nixpkgs: https://github.com/NixOS/nixpkgs/compare/master...aanderse:libapreq2

@volth how does this look to you?
