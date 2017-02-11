From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.maildev: init
Date: Sat, 11 Feb 2017 21:07:03 +0000
Message-ID: <20162.c279175791@nixpkgs.nixlore.dev>
In-Reply-To: <20162@nixpkgs.nixlore.dev>
References: <20162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20162#issuecomment-279175791
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems you have two things, updates to existing packages, and a new package in the same commit. Could you please split them so that it is easier to review?

The commit that brings in the new package should follow the pattern "package: Init at XXX" for the commit description, and the commits that updates packages should follow the pattern "package: XXX -> YYY" where XXX and YYY are versions. See [submitting-changes](https://nixos.org/nixpkgs/manual/#chap-submitting-changes) for further info.
