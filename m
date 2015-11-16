From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: method to get the module directory
Date: Mon, 16 Nov 2015 15:59:10 +0000
Message-ID: <10350.c157078424@nixpkgs.nixlore.dev>
In-Reply-To: <10350@nixpkgs.nixlore.dev>
References: <10350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10350#issuecomment-157078424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've missed `perl.libPrefix`. I suppose it's easiest to append `/*/*` or something like that.
