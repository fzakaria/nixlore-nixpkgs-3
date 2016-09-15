From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io service: remove
Date: Thu, 15 Sep 2016 06:55:06 +0000
Message-ID: <18615.c247250683@nixpkgs.nixlore.dev>
In-Reply-To: <18615@nixpkgs.nixlore.dev>
References: <18615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18615#issuecomment-247250683
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ericsagnes, thanks for your input. Those are the only two reasons. :-) It wouldn't even be difficult to upgrade the version, but upgrading would impose another lump of bloat on the project repo.

The release notes commit is forthcoming. I was thinking it should link to a git repo with a README.md containing instructions on how to add pump.io to `configuration.nix` as an external project. This way, the users (if any) will have a way to upgrade.
