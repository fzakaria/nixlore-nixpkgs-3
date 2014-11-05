From: "sheerun" <sheerun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nix-env -i to be interrupted using Control-C
Date: Wed, 05 Nov 2014 15:05:03 +0000
Message-ID: <2608.c61820233@nixpkgs.nixlore.dev>
In-Reply-To: <2608@nixpkgs.nixlore.dev>
References: <2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2608#issuecomment-61820233
X-GitHub-Login: sheerun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley It doesn't work on OSX, please reopen. C-z & kill leaves locks and prevents cleanup.
