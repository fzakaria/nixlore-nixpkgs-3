From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sun, 07 Jul 2019 01:00:31 +0000
Message-ID: <60436.r258605636@nixpkgs.nixlore.dev>
In-Reply-To: <60436@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#pullrequestreview-258605636
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I guess this fell off my radar. Sorry about that. Thanks for pinging me.

I ran this, created a file, saved, restarted the service and it was gone again. I'm probably doing something silly. Simple config:
```
  services.tiddlywiki.enable = true;
  services.tiddlywiki.listenOptions.port = 3000;
```

When I look under `/var/lib/tiddlywiki/tiddlers` I see the file I created, but it won't show up in the browser... Any suggestions?
