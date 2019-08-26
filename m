From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Mon, 26 Aug 2019 18:31:18 +0000
Message-ID: <67475.c524975034@nixpkgs.nixlore.dev>
In-Reply-To: <67475@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#issuecomment-524975034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, hopefully this comment makes it clear to most people that only this single file is copied.  Otherwise I'd fear that we'd exchange small early loss for a larger later loss (due to not noticing soon, as it's natural to assume that all configuration is copied).  I personally still think it might be better to instead somehow encourage version-controlling the config, but I'm not against this change.
