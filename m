From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Tue, 31 Mar 2020 19:20:04 +0000
Message-ID: <82920.c606822828@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-606822828
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 
oh I guess it would normally not make much sense :D
I basically wanted to keep my normal jabber server (ejabberd) running on the default port and setting prosody to some other port, but I couldn't find an easy way to do that.
configuring ejabberd to support jitsi also seemed a little bit complex for now.

EDIT:
would be cool if prosody could run on a socket so it wouldn't conflict with other jabber servers on the same machine. But maybe I should just run it inside a container
