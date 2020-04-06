From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openems: init at 0.35.0
Date: Mon, 06 Apr 2020 20:42:08 +0000
Message-ID: <69262.c610025884@nixpkgs.nixlore.dev>
In-Reply-To: <69262@nixpkgs.nixlore.dev>
References: <69262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69262#issuecomment-610025884
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/78772 is a good example.

Personally, i would break each commit into it's own separate PR (but only if it builds). So, I would cherry-pick the individual commits (which can be built off master), and when they get merged in, just drop the commits from this PR. Eventually, this should just include the `openems: init at XXXX` commit.

EDIT: grammar
