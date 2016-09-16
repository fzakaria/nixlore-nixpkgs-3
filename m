From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Fri, 16 Sep 2016 04:10:25 +0000
Message-ID: <17886.c247513916@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-247513916
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can split the overrideAttrs to separate PR? You can then add some documentation to Nixpkgs manual, it already references override and overrideDerivation.

Also there will be clash if/when https://github.com/NixOS/nixpkgs/pull/18455 is merged.
