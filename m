From: "goodwillcoding" <goodwillcoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild pollutes current directory with "result" symlink
Date: Sat, 24 Mar 2018 14:17:29 +0000
Message-ID: <12665.c375892587@nixpkgs.nixlore.dev>
In-Reply-To: <12665@nixpkgs.nixlore.dev>
References: <12665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12665#issuecomment-375892587
X-GitHub-Login: goodwillcoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar @rickynils 
In a related "issue" `nixos-rebuild`  `test`, `build`, `dry-build`, `dry-activate` also generate the `results` symlink. To me it seems like the `--no-out` should be applied there as well so it does not polute the system. I'll issue a PR unless this is somehow a desired behavior.
