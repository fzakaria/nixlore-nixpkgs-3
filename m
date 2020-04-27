From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 13:41:52 +0000
Message-ID: <86122.c619994141@nixpkgs.nixlore.dev>
In-Reply-To: <86122@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#issuecomment-619994141
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vscodium is same thing with different logo and modified `product.json` ([VSCodium/vscodium:prepare_vscode.sh@`cb04b93`#L19](https://github.com/VSCodium/vscodium/blob/cb04b93044fb74f4e0f74ac0951d34f4de1f2e5d/prepare_vscode.sh#L19)) and separate builds. For what I am aware since code in official repo is opensource, we can put any `product.json` and I do not see any reason to modify it by default.
> 
> I do not want to call it vscodium, as that's the name of their "open source" binaries, but for me these are as closed source as vscode binaries minus property plugins. Why not leave it as `vscode-oss`?

I think they disabled telemetry. Not sure if your build does the same.
