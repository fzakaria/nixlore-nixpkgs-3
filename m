From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqmlbind: init at 0.2.0
Date: Mon, 06 Mar 2017 10:21:44 +0000
Message-ID: <23547.rc104381979@nixpkgs.nixlore.dev>
In-Reply-To: <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev> <23547.patch.de8901a85fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547#discussion_r104381979
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cp test/. $out/share/qmlbind/test -avr
> +    cp testplugin/. $out/share/qmlbind/testplugin -avr
> +    cp examples/. $out/share/qmlbind/examples -avr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/seanchas116/libqmlbind;
> +    description = "C bindings for QML, used for binding to other languages";

```
license = with licenses; [ mit fdl13 ];
```

Do you want to maintain this package?
