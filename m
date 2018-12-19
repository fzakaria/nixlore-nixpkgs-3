From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vagrant: build and install vagrant-libvirt plugin
Date: Wed, 19 Dec 2018 07:26:56 +0000
Message-ID: <52413.r186413535@nixpkgs.nixlore.dev>
In-Reply-To: <52413@nixpkgs.nixlore.dev>
References: <52413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52413#pullrequestreview-186413535
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested installation in a user environment. ```vagrant-libvirt``` is present as system plugin afterwards and works as expected.

I'm just wondering why the sha256 changed for the ```mini_portile2``` gem.

Reviewed-by: calbrecht <calbrecht@users.noreply.github.com>
