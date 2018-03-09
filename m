From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: fix errors
Date: Fri, 09 Mar 2018 11:02:24 +0000
Message-ID: <36619.c371782382@nixpkgs.nixlore.dev>
In-Reply-To: <36619@nixpkgs.nixlore.dev>
References: <36619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36619#issuecomment-371782382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36619&attempt_id=e12809ab-3160-4e03-9670-b51bd33e855f)

Partial log (click to expand)
```
Type checking ./Text/PrettyPrint/Leijen/Test.idr
installing
Installing Text/PrettyPrint/Leijen.ibc to /nix/store/9hss5yqzxqgzd3qr5jipmjq87z6injsi-wl-pprint-2017-03-13/libs/wlpprint/Text/PrettyPrint
Installing Text/PrettyPrint/Leijen/Class.ibc to /nix/store/9hss5yqzxqgzd3qr5jipmjq87z6injsi-wl-pprint-2017-03-13/libs/wlpprint/Text/PrettyPrint/Leijen
Installing Text/PrettyPrint/Leijen/Test.ibc to /nix/store/9hss5yqzxqgzd3qr5jipmjq87z6injsi-wl-pprint-2017-03-13/libs/wlpprint/Text/PrettyPrint/Leijen
Installing 00wlpprint-idx.ibc to /nix/store/9hss5yqzxqgzd3qr5jipmjq87z6injsi-wl-pprint-2017-03-13/libs/wlpprint
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9hss5yqzxqgzd3qr5jipmjq87z6injsi-wl-pprint-2017-03-13
/nix/store/9hss5yqzxqgzd3qr5jipmjq87z6injsi-wl-pprint-2017-03-13
```
