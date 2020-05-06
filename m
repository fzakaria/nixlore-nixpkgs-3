From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 19:29:56 +0000
Message-ID: <86943.c624844764@nixpkgs.nixlore.dev>
In-Reply-To: <86943@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#issuecomment-624844764
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, sounds good. If someone merges [this](https://github.com/bb010g/betterdiscordctl/pull/59/commits/4473344bd6c47708a889b0d68d86ae79d4cc1451) (The installation derivation from that PR wouldn't be required as we handle that here) we can just wrap it to automatically use that flag here. Would indeed be a bit cleaner.

Edit: Oh, looks like that would only support the stable branch, as other binaries are [named](https://github.com/NixOS/nixpkgs/blob/bd4145016d137310be083a5e11062fdd2e07ba77/pkgs/applications/networking/instant-messengers/discord/default.nix#L17) [differently](https://github.com/NixOS/nixpkgs/blob/bd4145016d137310be083a5e11062fdd2e07ba77/pkgs/applications/networking/instant-messengers/discord/default.nix#L27). Would require a bit more than just merging that.
