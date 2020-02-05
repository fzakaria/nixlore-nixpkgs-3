From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add keyFiles option
Date: Wed, 05 Feb 2020 16:03:41 +0000
Message-ID: <79266.c582479522@nixpkgs.nixlore.dev>
In-Reply-To: <79266@nixpkgs.nixlore.dev>
References: <79266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79266#issuecomment-582479522
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the risk of omitting the quotation marks is too high (leaking secrets by accident) :thinking: 

EDIT: I expect such mistakes can be detected in eval-time by some type-checking.
