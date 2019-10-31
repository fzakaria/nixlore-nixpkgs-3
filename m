From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift service not working
Date: Thu, 31 Oct 2019 17:36:57 +0000
Message-ID: <72270.c548488030@nixpkgs.nixlore.dev>
In-Reply-To: <72270@nixpkgs.nixlore.dev>
References: <72270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72270#issuecomment-548488030
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, i don't have the directory but i had symlinks in ```~/.config/systemd/user```. One of them was ```redshift.service```.  All services in this directory didn't work.  After i deleted the links the problem was solved. Thanks for the help.
