From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nix-env -i to be interrupted using Control-C
Date: Wed, 05 Nov 2014 15:13:07 +0000
Message-ID: <2608.c61821589@nixpkgs.nixlore.dev>
In-Reply-To: <2608@nixpkgs.nixlore.dev>
References: <2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2608#issuecomment-61821589
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what locks? All of Nix's locks are kernel file locks that should be released automatically when the process is killed.
