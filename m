From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Mon, 09 Apr 2018 11:24:04 +0000
Message-ID: <38639.c379719435@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-379719435
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg `--arg config '{ allowUnsupportedPlatforms = true; }'`

@7c6f434c Sure. I think the mac users are the most affected by this issue, I'll let them decide if they want it.
