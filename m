From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insanity: polkit depends on spidermonkey
Date: Wed, 10 Aug 2016 00:36:55 +0000
Message-ID: <8989.c238734406@nixpkgs.nixlore.dev>
In-Reply-To: <8989@nixpkgs.nixlore.dev>
References: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989#issuecomment-238734406
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has just come to my attention and just for the record too...  the "work around" on debian/ubuntu land is to use the 0.105 version, before the change in the format for the config files, therefore before the spider monkey dependency.
