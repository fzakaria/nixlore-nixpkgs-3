From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Fixup some glib/gtk vala FTBFS
Date: Thu, 03 Oct 2019 19:28:39 +0000
Message-ID: <70344.c538090524@nixpkgs.nixlore.dev>
In-Reply-To: <70344@nixpkgs.nixlore.dev>
References: <70344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70344#issuecomment-538090524
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While at it, can you rename the font-manager homepage to https://github.com/FontManager/font-manager

We're actually using the pointless `repositories.git` attribute here.
And the actual homepage has a convenient link to the source repo.

I think I'll just remove the `repositories.git`.
