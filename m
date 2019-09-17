From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab module unsafe path transition after upgrade to 19.09
Date: Tue, 17 Sep 2019 19:32:26 +0000
Message-ID: <68972.c532368211@nixpkgs.nixlore.dev>
In-Reply-To: <68972@nixpkgs.nixlore.dev>
References: <68972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68972#issuecomment-532368211
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I put all state for web apps into `/var/www/`.

I didn't know about the parent directory permission restriction. Maybe that info needs to be added to the `statePath` option description?

As this is a systemd issue, should I close this?
