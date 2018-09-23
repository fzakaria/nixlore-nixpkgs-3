From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 11:20:10 +0000
Message-ID: <47059.c423809177@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423809177
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the libfolks integration work for you with the `LD_LIBRARY_PATH` hack? The need to restart the session is pretty annoying to testing.

I assume that libfolks is supposed to do some kind of contact syncing based on this https://github.com/andyholmes/gnome-shell-extension-gsconnect/wiki/Packaging#dependencies

But I'm not sure how to test this. I can see contacts when I open the thingy to send SMS messages. But I don't see any contacts in for example the gnome `Contacts` program.
