From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add explicit option to enable (remote) sudo
Date: Wed, 23 Oct 2019 21:42:21 +0000
Message-ID: <71849.c545648735@nixpkgs.nixlore.dev>
In-Reply-To: <71849@nixpkgs.nixlore.dev>
References: <71849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71849#issuecomment-545648735
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's _required_, but I figured it matches local sudo best (where _every_ command is run with sudo/as root).
