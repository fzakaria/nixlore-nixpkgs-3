From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-notify-send: init at 0.9
Date: Sun, 16 Aug 2020 10:32:05 +0000
Message-ID: <82814.rc471095642@nixpkgs.nixlore.dev>
In-Reply-To: <82814@nixpkgs.nixlore.dev>
References: <82814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82814#discussion_r471095642
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/weechat.xml b/doc/builders/packages/weechat.xml
> @@ -55,7 +55,7 @@
>  <programlisting>weechat.override {
>    configure = { availablePlugins, ... }: {
>      scripts = with pkgs.weechatScripts; [
> -      weechat-xmpp weechat-matrix-bridge wee-slack
> +      weechat-xmpp weechat-matrix-bridge wee-slack weechat-notify-send

I don’t think we need to list every weechat plugin in this example.
