From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] "libiconv" fixes re:musl
Date: Mon, 26 Mar 2018 02:27:18 +0000
Message-ID: <37835.c376028821@nixpkgs.nixlore.dev>
In-Reply-To: <37835@nixpkgs.nixlore.dev>
References: <37835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37835#issuecomment-376028821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37835&attempt_id=fd06301e-869c-4e7e-b9b1-7b00bdadb468)

Attempted: gettext, glib

The following builds were skipped because they don't evaluate on x86_64-darwin: man-db

Partial log (click to expand)
```
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (3.81 MiB download, 19.39 MiB unpacked):
  /nix/store/20pwll8n93nman9111ijcijj6ym9g5ms-gettext-0.19.8
  /nix/store/3268906wlw844pycghcf2npcb40nkafj-glib-2.56.0
copying path '/nix/store/20pwll8n93nman9111ijcijj6ym9g5ms-gettext-0.19.8' from 'https://cache.nixos.org'...
copying path '/nix/store/3268906wlw844pycghcf2npcb40nkafj-glib-2.56.0' from 'https://cache.nixos.org'...
/nix/store/20pwll8n93nman9111ijcijj6ym9g5ms-gettext-0.19.8
/nix/store/3268906wlw844pycghcf2npcb40nkafj-glib-2.56.0
```
