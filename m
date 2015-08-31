From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: accept `--argv0` flag
Date: Mon, 31 Aug 2015 07:21:18 +0000
Message-ID: <9562.c136286155@nixpkgs.nixlore.dev>
In-Reply-To: <9562@nixpkgs.nixlore.dev>
References: <9562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9562#issuecomment-136286155
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem in all this is IMHO that the content/meaning of `$0` is [rather under-specified](http://stackoverflow.com/questions/2050961/is-argv0-name-of-executable-an-accepted-standard-or-just-a-common-conventi).
