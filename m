From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-messenger: init
Date: Sat, 25 Aug 2018 10:50:37 +0000
Message-ID: <45605.rc212795678@nixpkgs.nixlore.dev>
In-Reply-To: <45605.rc212742331@nixpkgs.nixlore.dev>
References: <45605@nixpkgs.nixlore.dev> <45605.rc212742331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45605#discussion_r212795678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix b/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cp -r --parents share/applications $out
> +    cp -r --parents share/pixmaps $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple and Convenient Messaging App for VK";
> +    homepage = https://vk.com/messenger;
> +    license = licenses.free;

@dotlambda this is not right, but VK Messenger doesn't really have a defined license
