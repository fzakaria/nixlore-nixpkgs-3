From: "Lukezi104" <Lukezi104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-wanxiang: split variants, -> 18.4.3
Date: Mon, 28 Dec 2026 18:44:24 +0000
Message-ID: <601278.c8160610899@nixpkgs.nixlore.dev>
In-Reply-To: <601278@nixpkgs.nixlore.dev>
References: <601278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601278#issuecomment-8160610899
X-GitHub-Login: Lukezi104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228184424.Rvow5ExpE0fdFe5t1SWl_w1ucmrS0vqIohmynyD1n4g@z>

Tested `de8d6cb` (the default `base` variant) with `fcitx5-rime` on NixOS 26.11, and confirmed it fixes #598597 — both emoji candidates and Simplified → Traditional (通繁/港繁/臺繁) conversion work as expected.

Sorry to bother you, @rc-zb — it seems this PR currently has a merge conflict with `master`. Would you mind rebasing it so this can move forward whenever you have time?
