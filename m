From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium/plugins: use jq for extracting the Flash version
Date: Thu, 18 Feb 2016 18:49:19 +0000
Message-ID: <13094.c185855969@nixpkgs.nixlore.dev>
In-Reply-To: <13094@nixpkgs.nixlore.dev>
References: <13094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13094#issuecomment-185855969
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found 'em:

```
/nix/store/ds7k5bdhy9a8c9dq6ag3m12akq03ff4b-chromium-47.0.2526.106/bin/chromium:
#! /nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash -e
exec /nix/store/ml8lkib70yhs4cvvz8sh033g5j099sfr-chromium-47.0.2526.106/libexec/chromium/chromium '--ppapi-flash-path=/nix/store/3nhny91c155qx7y8v1rzhvw0v3br8y7x-chromium-binary-plugins-flash/lib/libpepflashplayer.so' '--ppapi-flash-version=/nix/store/3nhny91c155qx7y8v1rzhvw0v3br8y7x-chromium-binary-plugins-flashVersion' "${extraFlagsArray[@]}" "$@"

/nix/store/n78r19gc881ykyqpsrqna3h033k58m21-chromium-47.0.2526.106/bin/chromium:
#! /nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash -e
exec /nix/store/08sk6br0cjbgld3q9hr8iq5nf9yan01y-chromium-47.0.2526.106/libexec/chromium/chromium '--ppapi-flash-path=/nix/store/3nhny91c155qx7y8v1rzhvw0v3br8y7x-chromium-binary-plugins-flash/lib/libpepflashplayer.so' '--ppapi-flash-version=/nix/store/3nhny91c155qx7y8v1rzhvw0v3br8y7x-chromium-binary-plugins-flashVersion' "${extraFlagsArray[@]}" "$@"
```
