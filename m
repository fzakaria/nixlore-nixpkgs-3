From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Thu, 06 Jun 2019 06:23:44 +0000
Message-ID: <62743.rc291034625@nixpkgs.nixlore.dev>
In-Reply-To: <62743.rc290963665@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev> <62743.rc290963665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#discussion_r291034625
X-GitHub-Login: oxzi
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

I think I'm going to like RFC 0045, thanks for mentioning.
