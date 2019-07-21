From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: allow configuration of net frontend and backend
Date: Sun, 21 Jul 2019 21:26:10 +0000
Message-ID: <65212.c513588866@nixpkgs.nixlore.dev>
In-Reply-To: <65212@nixpkgs.nixlore.dev>
References: <65212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65212#issuecomment-513588866
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange; I checked [my changes](https://github.com/NixOS/nixpkgs/pull/64815/files) and there wasn't a frontend configuration before. I also grepped for `net user` and `netdev` and nothing in installer tests comes up. So - how did it work before?
