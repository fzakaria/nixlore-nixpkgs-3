From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink: broken on xorg.server > 1.19.6
Date: Mon, 04 Nov 2019 20:47:29 +0000
Message-ID: <62871.c549539750@nixpkgs.nixlore.dev>
In-Reply-To: <62871@nixpkgs.nixlore.dev>
References: <62871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62871#issuecomment-549539750
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyJhb I was able to get it working with the current nixos-unstable channel. (I was having trouble in a Virtualbox VM, but got it to work on a laptop and on a different hypervisor... thanks @peterhoeg!)

Any chance you could try unstable as a test?
Also, what specific hardware model are you using?
