From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloop: 1.2.5 -> 1.3.2
Date: Mon, 24 Jun 2019 18:05:09 +0000
Message-ID: <62812.c505117712@nixpkgs.nixlore.dev>
In-Reply-To: <62812@nixpkgs.nixlore.dev>
References: <62812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62812#issuecomment-505117712
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to launch the server from the cli you have to pass the location manually, I'm not sure how to fix that and I honestly don't intend to try as I do not use it this way. However you can use the systemd service with services.bloop.install = true or just run the command blp-server.

For the second part, right now I don't know what causes it. It's not really a blocker because running the cli without a command is not really the way you want to use bloop anyway but it is definitely annoying.
