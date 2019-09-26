From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.adb (Android Debug Bridge) fails to build
Date: Thu, 26 Sep 2019 16:26:14 +0000
Message-ID: <45037.c535581978@nixpkgs.nixlore.dev>
In-Reply-To: <45037@nixpkgs.nixlore.dev>
References: <45037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45037#issuecomment-535581978
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to install with
```nix-env -f channel:nixos-16.03 -iA haskellPackages.adb```

Unfortunately there is no adb binary n my path, and no bin directory in the adb store path.
Any ideas what is going on?
