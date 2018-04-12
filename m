From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eq10q: fix build with glibc 2.27
Date: Thu, 12 Apr 2018 15:43:00 +0000
Message-ID: <38855.c380850831@nixpkgs.nixlore.dev>
In-Reply-To: <38855@nixpkgs.nixlore.dev>
References: <38855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38855#issuecomment-380850831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38855&attempt_id=2d300440-4602-4c12-8a48-dcacd8a4b245)

Attempted: eq10q

Partial log (click to expand)
```
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/combopix/hpf.png
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/combopix/peak.png
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/combopix/loshelf.png
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/icons
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/icons/logodynamics.png
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/icons/logoeq10q.png
-- Installing: /nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2/var/empty/local/lib/lv2/sapistaEQv2.lv2/gui/icons/logobassup.png
glibPreFixupPhase
post-installation fixup
/nix/store/rvdjbljvyrw97bfql1wwn48dzrfjpikr-eq10q-2.2
```
