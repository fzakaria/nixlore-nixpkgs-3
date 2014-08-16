From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_client: 3.0.13.1 -> 3.0.16
Date: Sat, 16 Aug 2014 08:18:50 +0000
Message-ID: <3523.c52387271@nixpkgs.nixlore.dev>
In-Reply-To: <3523@nixpkgs.nixlore.dev>
References: <3523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3523#issuecomment-52387271
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the client runs, if you remove qt.conf and use the provided libquazip library instead of building it the one added in this commit. Progress, but I'm not yet sure exactly why these changes helped. Also clicking on 'Settings' -> 'Plugins' -> 'Get more plugins' says that it can't load libQt5Core.so.5.

The only thing qt.conf does is refer qt to the plugins directory, but the plugins work  themselves seem to work without that reference.
