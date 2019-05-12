From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Sun, 12 May 2019 23:09:23 +0000
Message-ID: <61321.c491637112@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-491637112
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why we can't reproduce the error anymore - see explanation in https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491636865.

@andir, could you incorporate https://github.com/flokli/nixpkgs/commit/92600a90e248aa27f2aedcce4ad309f987a390df into this PR, and drop https://github.com/andir/systemd/commit/51077a9c021431437d426037c2a8281cc21df38c from your systemd branch?

I'll try having a look at how to best fix `nixops send-keys`.
