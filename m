From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 67.0.1 -> 67.0.2
Date: Wed, 12 Jun 2019 09:19:33 +0000
Message-ID: <63016.c501191230@nixpkgs.nixlore.dev>
In-Reply-To: <63016@nixpkgs.nixlore.dev>
References: <63016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63016#issuecomment-501191230
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar thought just never tried to debug it.. On hydra it seems to work just fine (most of the time) since the hosts either are busy enough or are not running a high amount of parallel builds.

I am wondering if we can just increase some amount of buffer space on the sockets (from within GNU make)?
