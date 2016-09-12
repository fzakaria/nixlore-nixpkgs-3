From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Mon, 12 Sep 2016 20:40:44 +0000
Message-ID: <18041.c246485164@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-246485164
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!

It would be nice to have a cleanup now. First I'll add `mkdir -p /var/log/displaylink` to the service. Second, try:

1) Removing `modesetting` from `videoDrivers`;
2) Reverting "Try to fix things" commit;

and see if it works without one or both of them.
