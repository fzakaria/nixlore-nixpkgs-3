From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdImage: add option to enable bzip2 compression
Date: Mon, 30 Sep 2019 21:48:34 +0000
Message-ID: <69865.c536767076@nixpkgs.nixlore.dev>
In-Reply-To: <69865@nixpkgs.nixlore.dev>
References: <69865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69865#issuecomment-536767076
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to backport this; 19.09 has, I think, around 200MiB of headroom. It's unlikely to receive changes using up the slack.

In the event that it does, and that it's not an error, then I guess we may as well backport it. The only reason not to backport it is that it's not a *needed* change.
