From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Wed, 29 Mar 2017 12:13:00 +0000
Message-ID: <24432.c290070902@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-290070902
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be rather fond of such a change :+1: 

I've solved the second issue with `makeWrapper` and passing a custom php config via the `-c` flag instead of using the environment variable:
https://github.com/mogria/rhymebin/blob/master/default.nix
