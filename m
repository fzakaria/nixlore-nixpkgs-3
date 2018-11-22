From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: tell Helm what version it is
Date: Thu, 22 Nov 2018 15:24:23 +0000
Message-ID: <50918.c441061902@nixpkgs.nixlore.dev>
In-Reply-To: <50918@nixpkgs.nixlore.dev>
References: <50918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50918#issuecomment-441061902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50918&attempt_id=05184144-a1ae-4044-ad26-eb73b090d10d)

Attempted: kubernetes-helm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin
shrinking /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin/bin/rudder
shrinking /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin/bin/helm
shrinking /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin/bin/tiller
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin/bin
patching script interpreter paths in /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin
checking for references to /build in /nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/z7km0h85sj0cmqda0hf8g3y4qabs8j9j-helm-2.11.0-bin
```
