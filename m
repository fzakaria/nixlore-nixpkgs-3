From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 10:52:22 +0000
Message-ID: <603606.rc4976378259@nixpkgs.nixlore.dev>
In-Reply-To: <603606.rc4973426904@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.rc4973426904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4976378259
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218105222.a_pSF_ICS_Zu3r8JgbbtHCVLXh_Aep92TpYW2EsMd8M@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,400 @@
> [...]
> -      substituteInPlace \
> -        packages/desktop/src/main/windows/appearance.ts \
> -        packages/desktop/src/main/windows/early.ts \
> -        packages/desktop/src/main/service/desktop-cli.ts \
> -        packages/desktop/src/main/service/sidecar-probe.ts \
> -        --replace-fail "process.resourcesPath" "'$out/opt/opencode-desktop/resources'"
> -    '';
> +  zigHashes = {

i should have fixed it, tell me if you like it and then i can try to build it with nixpkgs-review
