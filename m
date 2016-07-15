From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 11:41:06 +0000
Message-ID: <16978.c232930874@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232930874
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I suspect corresponding code is in Perl ...

@abbradar Yes, the cause seems to be in the `link` function of [setup-etc.pl](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/setup-etc.pl#L61).
