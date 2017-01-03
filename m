From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with a string instead of a list as maintainers
Date: Tue, 03 Jan 2017 12:42:21 +0000
Message-ID: <21610.c270106427@nixpkgs.nixlore.dev>
In-Reply-To: <21610@nixpkgs.nixlore.dev>
References: <21610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21610#issuecomment-270106427
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that nixpkgs-lint doesn't detect this condition, but it *is* [documented](http://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) to be a list.
