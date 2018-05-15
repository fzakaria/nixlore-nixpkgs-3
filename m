From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smbldaptools package is trying to look for configuration files within /nix/store
Date: Tue, 15 May 2018 20:02:21 +0000
Message-ID: <40504.c389295014@nixpkgs.nixlore.dev>
In-Reply-To: <40504@nixpkgs.nixlore.dev>
References: <40504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40504#issuecomment-389295014
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So usually this is solved by adding something like ```--confdir=/etc``` to configureFlags.

The problem right now is I can't downloaded the source url. Can you find a working mirror for this? GNA.org is no longer around.
