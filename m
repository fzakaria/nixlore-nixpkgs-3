From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox stopped working since update to 3.8.5 on 32 bit machine
Date: Thu, 20 Aug 2015 18:09:47 +0000
Message-ID: <9338.c133103991@nixpkgs.nixlore.dev>
In-Reply-To: <9338@nixpkgs.nixlore.dev>
References: <9338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9338#issuecomment-133103991
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably, because with 3.8.4, dropbox' qt dependency has been upgraded to 5.4, while current nixos-stable is still on 5.3
@maggesi I bet you're on stable, right?

Not sure if we should backport qt 5.4 to stable, or just downgrade dropbox to 3.6.9 and hope it keeps working till there is a new stable release.
