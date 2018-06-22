From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init androidenv.buildGradleApp
Date: Fri, 22 Jun 2018 01:26:04 +0000
Message-ID: <41855.c399292157@nixpkgs.nixlore.dev>
In-Reply-To: <41855@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855#issuecomment-399292157
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggested reflex-platform only because I think `nixpkgs` is the wrong place (edit: at least right now), and reflex-platform is the intended consumer. Though this isn't specific to reflex-platform morally speaking, it sure is in terms of implementation; I would not recommend others to use this generally without a big warning about it being unfeatured, buggy, unstable, and wip. It's pretty much only well suited for the very specific thing that reflex-platform does with it, and it's not even particularly good at that.
