From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Wed, 18 Dec 2019 09:41:58 +0000
Message-ID: <75054.rc359242860@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc357636174@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc357636174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r359242860
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  #postFixup = ''
> +  #  wrapQtApp $out/bin/dupeguru
> +  #'';
> +
> +  #dontWrapQtApps = true;
> +
> +  #preFixup = ''
> +  #  makeWrapperArgs+=("''${gappsWrapperArgs[@]}")

I take that back, testing this change on my laptop is impossible, @worldofpeace tag!
