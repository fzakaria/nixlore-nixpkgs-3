From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto fonts and tools: update to newer tagged releases
Date: Mon, 28 May 2018 00:39:32 +0000
Message-ID: <31543.c392392121@nixpkgs.nixlore.dev>
In-Reply-To: <31543@nixpkgs.nixlore.dev>
References: <31543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31543#issuecomment-392392121
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that this PR increased the size of the noto-fonts closure from 25 MiB to 302 MiB.

I agree that this is not going to work. We should see what Debian is doing differently, because KDE upstream would like us to supply all weights and styles of Noto for Plasma.
