From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Sun, 09 Sep 2018 18:00:20 +0000
Message-ID: <46401.c419733351@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-419733351
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many users do we think this is relevant for?

One of the teams at my company has a fairly large Nix codebase, and they generally do not try to keep up with the 6 month release cycle of NixOS. I try to push them to stay within a year, e.g. the most recent upgrade was from 17.03 to 18.03. But generally I think NixOS's lack of support for things beyond 6 months is pretty bad for large companies. I would advocate for either year long support windows or occasional LTS releases.
