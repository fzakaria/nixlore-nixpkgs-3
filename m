From: "nuclearsandwich" <nuclearsandwich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Fri, 11 May 2018 15:31:56 +0000
Message-ID: <11713.c388399023@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-388399023
X-GitHub-Login: nuclearsandwich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for clarifying. If I may summarize: `nix-shell -p .... 30 or 40 ROS packages` is fragile. Does nix have any notion of metapackages or package groups that would enable the use of say `nix-shell -p ros-kinetic` backed by a single or minimal number of path extensions?


> I don't think this is a fatal issue in general, just an observation I wanted to share because it's not often you have things like exec fail due to environment size!

No indeed. It's a neat trick!
