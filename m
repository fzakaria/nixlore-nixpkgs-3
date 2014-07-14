From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent tests failure due to X server not starting
Date: Mon, 14 Jul 2014 06:49:35 +0000
Message-ID: <3214.c48870058@nixpkgs.nixlore.dev>
In-Reply-To: <3214@nixpkgs.nixlore.dev>
References: <3214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3214#issuecomment-48870058
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility: https://github.com/torvalds/linux/commit/0a6659bdc5e8221da99eebb176fd9591435e38de
This seems to be the real cause, as blacklisting the bochs-drm kernel module works with no other changes needed.
