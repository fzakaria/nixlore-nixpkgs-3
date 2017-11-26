From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix on Darwin
Date: Sun, 26 Nov 2017 23:41:52 +0000
Message-ID: <31637.c347048698@nixpkgs.nixlore.dev>
In-Reply-To: <31637@nixpkgs.nixlore.dev>
References: <31637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31637#issuecomment-347048698
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've reworked this to utilize patches instead. The platform_apple.cmake patch is still about 400 lines but that's a little bit better than having a .cmake file. Either way this is about as good as we can get it to work properly on Darwin.

Does this look okay to merge? It certainly adds more complexity, but you can always just get rid of the broken patch files on update.
