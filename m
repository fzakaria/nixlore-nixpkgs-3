From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: 3.2.1 -> 3.2.2
Date: Thu, 20 Sep 2018 06:46:39 +0000
Message-ID: <46936.c423060227@nixpkgs.nixlore.dev>
In-Reply-To: <46936@nixpkgs.nixlore.dev>
References: <46936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46936#issuecomment-423060227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46936&attempt_id=e08f88c9-45df-4914-b5f7-83e9cec0e4fe)

Attempted: xercesc

Partial log (click to expand)
```
shrinking /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/bin/DOMPrint
shrinking /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/bin/SAX2Count
shrinking /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/bin/SEnumVal
shrinking /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/bin/CreateDOMDocument
shrinking /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/bin/EnumVal
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/lib  /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2
checking for references to /build in /nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2...
/nix/store/xs94giqhnlz5bzrrvy36r4fpyyg5m64w-xerces-c-3.2.2
```
