From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 14:36:26 +0000
Message-ID: <38639.c380123637@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380123637
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So which is the current recommendation to work with this configuration:
- `allowBroken` to true to get linux-pinned packages built on other platforms, e.g. try to fix those and enable `unix`
- `allowUnsupportedPlatform` to true for stuff like `libseccomp`

@shlevy Can we have a hint in the documentation please.
