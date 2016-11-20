From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Sun, 20 Nov 2016 20:17:41 +0000
Message-ID: <20576.c261802484@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-261802484
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KMail starts for me, but I still have problems with Akonadi. I'm blocked on #20585 at the moment.

One thing to note: because Akonadi registers a D-Bus service, it will not work correctly unless installed into the user or system environment, i.e. kdepim applications cannot be run from the store.
