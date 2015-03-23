From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Mon, 23 Mar 2015 22:47:42 +0000
Message-ID: <6732.c85236539@nixpkgs.nixlore.dev>
In-Reply-To: <6732@nixpkgs.nixlore.dev>
References: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-85236539
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm using /run to write temporary files.  I think this is good, but I still don't understand domenkozar's security concerns.  Granted it is all a little academic since any rogue process can download the private ssh keys right from the metadata server.
