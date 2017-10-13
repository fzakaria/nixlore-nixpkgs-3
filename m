From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-xmpp: init at 2017-08-30
Date: Fri, 13 Oct 2017 11:51:12 +0000
Message-ID: <30367.rc144532847@nixpkgs.nixlore.dev>
In-Reply-To: <30367.patch.4ce42a40c155@nixpkgs.nixlore.dev>
References: <30367@nixpkgs.nixlore.dev> <30367.patch.4ce42a40c155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30367#discussion_r144532847
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/weechat-xmpp/default.nix b/pkgs/applications/networking/instant-messengers/weechat-xmpp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ./libpath.patch
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A fork of the jabber plugin for weechat";
> +    homepage = "https://github.com/sleduc/weechat-xmpp";
> +    maintainers = with maintainers; [ ma27 ];
> +    license = licenses.gpl3;

`gpl3Plus`
