From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new: 4 extra test/examples for the apache redwax modules
Date: Sun, 22 Dec 2024 16:49:53 +0000
Message-ID: <82657.c2558516452@nixpkgs.nixlore.dev>
In-Reply-To: <82657@nixpkgs.nixlore.dev>
References: <82657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82657#issuecomment-2558516452
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok - clear. Do I need to signal that a firewall needs to be opened (as I cannot quite contain it a 100% to local traffic on localhost) ? Or fine to not do so.

The tests run all in VMs. If you need to setup a client-server system just define two VMs. I did something like that in the cockpit tests.
