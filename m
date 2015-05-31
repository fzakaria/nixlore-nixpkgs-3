From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Sun, 31 May 2015 15:59:02 +0000
Message-ID: <7771.c107212827@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-107212827
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I was finally able to build my system, so I was now able to build my configuration with this service. Unfortunately it fails to start and I'd really like to find out why, but I guess I'm a bit lost here, as I don't have a clue how to debug this stuff.

Can someone please review my `systemd.services.taskwarrior` set and tell me what I must do differently?

Also I'm insecure with the whole certificate stuff taskserver needs, so if someone could give me an introduction how to set it up correctly, I'd highly appreciate that!
