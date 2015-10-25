From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Unity3D
Date: Sun, 25 Oct 2015 17:00:31 +0000
Message-ID: <10452.c150942879@nixpkgs.nixlore.dev>
In-Reply-To: <10452@nixpkgs.nixlore.dev>
References: <10452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10452#issuecomment-150942879
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, maybe we should replace the full libcef... I've started on packaging it a few years ago, but haven't picked up on it again: https://github.com/NixOS/nixpkgs/compare/master...aszlig:chromium-embedded

That way, we can not only replace it for Unity3d, but a few other packages which use it (for example Desurium).
