From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-trim: init at 0.2.3
Date: Sun, 08 Mar 2020 09:31:28 +0000
Message-ID: <81992.r370816447@nixpkgs.nixlore.dev>
In-Reply-To: <81992@nixpkgs.nixlore.dev>
References: <81992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81992#pullrequestreview-370816447
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

What an awesome package! Tested to work on Linux, though there seems like an upstream bug: see https://github.com/foriequal0/git-trim/issues/55 . I'll approve the package in the meantime as it all LGTM, but if upstream fixes that issue, it'd be nice to `fetchpatch` a fix for it while this PR is still open :).

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
