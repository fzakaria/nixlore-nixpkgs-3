From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerchute-serial-shutdown: init at 1.6.1.301
Date: Fri, 25 Sep 2026 17:13:04 +0000
Message-ID: <566629.c5836428755@nixpkgs.nixlore.dev>
In-Reply-To: <566629@nixpkgs.nixlore.dev>
References: <566629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566629#issuecomment-5836428755
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925171304.2RgKj-hEVDTTE79gEWqsV1TbxHoySN-cQtgMpIb_SzM@z>

This PR was flagged with `7.unmaintained`, but the package already declares `maintainers = with lib.maintainers; [ shymega ];` in its `meta` block, so the label no longer reflects the current state of the code (it looks like it was applied before that commit and never re-evaluated). Removed the stale label rather than pushing a no-op change.
