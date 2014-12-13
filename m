From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "virtualbox: Enable hardening by default" breaks VirtualBox
Date: Sat, 13 Dec 2014 07:53:49 +0000
Message-ID: <5283.c66868869@nixpkgs.nixlore.dev>
In-Reply-To: <5283@nixpkgs.nixlore.dev>
References: <5283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5283#issuecomment-66868869
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR my issue was due to some permissions going wrong on /tmp/.vbox-$USER-ipc in case anyone wonders in the future. Removing the file made the problem fix itself.

And pushed fix works for the issue at hand too ;)
