From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 06:05:07 +0000
Message-ID: <55587.rc255813615@nixpkgs.nixlore.dev>
In-Reply-To: <55587.rc255731169@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.rc255731169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r255813615
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  meta = with stdenv.lib; {
> +    inherit version;
> +    description = ''Cross-platform application for configuring any YubiKey over all USB interfaces.'';
> +    homepage = https://developers.yubico.com/yubikey-manager-qt/;
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.cbley ];
> +    platforms = platforms.linux;
> +    homepage = "https://github.com/Yubico";

Oh, that was silly, wasn't it!? I should not change something without running `nix-build` again...
