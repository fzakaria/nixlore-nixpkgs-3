From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [14.12] Containers fixes
Date: Fri, 12 Dec 2014 19:24:26 +0000
Message-ID: <5309.c66821602@nixpkgs.nixlore.dev>
In-Reply-To: <5309@nixpkgs.nixlore.dev>
References: <5309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5309#issuecomment-66821602
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'm not exactly sure, it might, but there could be some options that nixos-containers do not need. For example nixos-containers do not need these imports:

```
+  imports = [
+    ../installer/cd-dvd/channel.nix
+    ./minimal.nix
+    ./clone-config.nix
+  ];
```
