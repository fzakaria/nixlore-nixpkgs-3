From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: clean up hourly by default
Date: Fri, 01 Jan 2027 14:51:46 +0000
Message-ID: <609799.c8283615699@nixpkgs.nixlore.dev>
In-Reply-To: <609799@nixpkgs.nixlore.dev>
References: <609799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609799#issuecomment-8283615699
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101145146.YuxBRQB5gP9fg2bdTyg5f6D7Vx9I3PZFzRa1k7rkBdE@z>

I disagree: It's not about the machine not doing work while sleeping. It is about the timer not running. For me personally the name was misleading, as I expected that a 1d cleanup timer would lead to daily cleanup, independent of how long the machine is active.

I don't feel strongly about this though so I'm happy to accept your opinion as the maintainer and I have reverted the rename and added the release notes.
