From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepim requires gnupg at runtime
Date: Mon, 04 Apr 2016 08:10:26 +0000
Message-ID: <5709.c205184267@nixpkgs.nixlore.dev>
In-Reply-To: <5709@nixpkgs.nixlore.dev>
References: <5709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5709#issuecomment-205184267
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I think the options are:
 1) ship code that crashes reproducibly for very normal mail (if you have one signed mail, kmail will always crash on it)
 2) make gnupg a required dep, is there othere pgp software or is pgp still considered an optional feature for mail clients?
 3) add a patch that stops the crash in the nix package
 4) stop shipping kmail
