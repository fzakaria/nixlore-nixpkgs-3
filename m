From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iops: don't build on darwin
Date: Wed, 11 Nov 2015 07:32:53 +0000
Message-ID: <10942.c155693006@nixpkgs.nixlore.dev>
In-Reply-To: <10942@nixpkgs.nixlore.dev>
References: <10942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10942#issuecomment-155693006
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra reports it builds fine on the two Linux platforms. These *64 identifiers are rather hacks (concerning large file support) and not all libcs provide them. I'll remove darwin from platforms for now.
