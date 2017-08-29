From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 channel asks user to install unavailable and outdated version of oraclejdk8
Date: Tue, 29 Aug 2017 17:44:58 +0000
Message-ID: <28632.c325740737@nixpkgs.nixlore.dev>
In-Reply-To: <28632@nixpkgs.nixlore.dev>
References: <28632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28632#issuecomment-325740737
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mkDerivation` function is passed an attribute set/map, so those attributes.  I'm not sure what else is there to explain.
