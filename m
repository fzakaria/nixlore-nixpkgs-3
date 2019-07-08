From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Mon, 08 Jul 2019 17:55:11 +0000
Message-ID: <64262.c509328041@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#issuecomment-509328041
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve added a commit to patch all of the PATHS lines.

As far as the runtime issue, I imagine that Weechat is just calling whichever Python, etc. are on the PATH. Do you think I should try to patch the C code itself to hardcode the paths instead?
