From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building nixpkgs.haskell.packages.ghcjs.distributive fails
Date: Mon, 11 Jun 2018 18:21:17 +0000
Message-ID: <41806.c396338122@nixpkgs.nixlore.dev>
In-Reply-To: <41806@nixpkgs.nixlore.dev>
References: <41806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41806#issuecomment-396338122
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer This issue is emblematic of some kind of deeper issue, isn't it? The clashing of core lib versions shouldn't be possible. `distributive` surely isn't the only package with the problem, and I'm guessing we can fix it in nixpkgs, right? If so, I'd say leave this open.
