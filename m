From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaposix: init at 33.4.0
Date: Sun, 19 Feb 2017 10:09:35 +0000
Message-ID: <22974.c280908854@nixpkgs.nixlore.dev>
In-Reply-To: <22974@nixpkgs.nixlore.dev>
References: <22974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22974#issuecomment-280908854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this file started using `hydraPlatforms` instead of `platforms`; I'll fix that everywhere.

@Unode: do you want to become `meta.maintainer` for the package?  It mainly means that people interested in the package will know whom to contact and you may be getting e-mails from Hydra whenever the build status of the package changes.
