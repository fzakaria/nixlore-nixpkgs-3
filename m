From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Wed, 05 Jun 2019 22:43:32 +0000
Message-ID: <62743.rc290963665@nixpkgs.nixlore.dev>
In-Reply-To: <62743.patch.d81e7bdf45e6@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev> <62743.patch.d81e7bdf45e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#discussion_r290963665
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp weechat_otr.py $out/share/weechat_otr.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/mmb/weechat-otr;

Quotes round url is now standard I think
