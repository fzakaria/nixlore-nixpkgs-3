From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unset mutableUsers requires a json file?
Date: Wed, 10 Sep 2014 09:51:40 +0000
Message-ID: <4016.c55093822@nixpkgs.nixlore.dev>
In-Reply-To: <4016@nixpkgs.nixlore.dev>
References: <4016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4016#issuecomment-55093822
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've committed a fix.

Note that `require` is deprecated and not recognised in all situations. Please write `imports = [ ... ]` instead.
