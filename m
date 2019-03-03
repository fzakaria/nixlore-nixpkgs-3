From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Sun, 03 Mar 2019 23:42:20 +0000
Message-ID: <56748.c469078003@nixpkgs.nixlore.dev>
In-Reply-To: <56748@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#issuecomment-469078003
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've got icons. Might be some version mismatch or something (I've gotten that with xournal installed from nix-env before).

Or could be that we need to wrap with `wrapGAppsHook` (I installed it, though I'm IIRC the icons worked when running directly from `results/bin` too).
