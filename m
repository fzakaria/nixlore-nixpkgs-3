From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 23 Nov 2026 21:58:51 +0000
Message-ID: <584562.c7115170890@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7115170890
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123215851.h9DpnwMAttoTcxNsQpIh0XYYd9Dcrh06sZm1HWh-XXA@z>

I did some updates just now which clear some now useless flags and fixes WebGL which was not working before on Linux. (I don't think we ever had WebGL working on Linux in nixpkgs before 😬 )

Also see: https://github.com/LadybirdBrowser/ladybird/issues/15448

EDIT: Not sure if it works with Mesa Drivers and Radeon GPUs, so if someone could test that from this that would be great, all you have to do is build ladybird from this PR and go to https://get.webgl.org/ and you should see a cube spinning and it should say "Your browser supports WebGL".
