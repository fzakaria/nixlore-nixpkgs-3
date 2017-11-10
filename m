From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Fri, 10 Nov 2017 22:34:59 +0000
Message-ID: <29250.c343605149@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-343605149
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to trim down systemd

To the best of my knowledge, it's not possible. You can only run some of
the more usable alternative daemons (like syslog) in parallel.
