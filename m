From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: support platform=... scheme for autoExtraComponents
Date: Sun, 04 Feb 2018 01:25:55 +0000
Message-ID: <34574.c362871950@nixpkgs.nixlore.dev>
In-Reply-To: <34574@nixpkgs.nixlore.dev>
References: <34574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34574#issuecomment-362871950
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, @dotlambda, that is a mistake of scheduling a build job even though it doesn't know what to build. I believe I've fixed them now, and am working to deploy a change on the job creation side, and have started to add a  check to the builders to catch similar errors there too. Thanks for the ping.

Fixed in these commits:

 - https://github.com/NixOS/ofborg/commit/c1bfe1b01cad532e5dbea13e4ebae5d01b457496
 - https://github.com/NixOS/ofborg/commit/28d2d3c28d9b3b478b8f51b80160fce2ebfb5d41
