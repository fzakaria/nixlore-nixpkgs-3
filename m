From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Sat, 17 Nov 2018 15:02:58 +0000
Message-ID: <50455.c439623492@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-439623492
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what changed. If I run ``eval `ssh-agent`;ssh-add id_rsa``, it does work (which is the only way it is documented to work, AFAIK). 

The way I would like to see it work on NixOS is that ssh-add would be compiled to run whatever is required depending on configuration.nix such that the user (i.e. me) doesn't need to know about the details anymore. 

So, perhaps there is no issue and this can be closed.
