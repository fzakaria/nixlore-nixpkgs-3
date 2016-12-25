From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage2: Fix behavior when invoked with some early mounts present
Date: Sun, 25 Dec 2016 23:05:44 +0000
Message-ID: <21370.r14369114@nixpkgs.nixlore.dev>
In-Reply-To: <21370@nixpkgs.nixlore.dev>
References: <21370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21370#pullrequestreview-14369114
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on my own system and this seems a fairly safe change.

I'll wait for others to possibly test/review for some time (just to be safe as this touches a fairly critical piece of code after all).

Reviewed-by: abbradar <abbradar@users.noreply.github.com>
