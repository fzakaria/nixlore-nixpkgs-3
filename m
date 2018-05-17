From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] App::St: 1.1.2 -> 1.1.4
Date: Thu, 17 May 2018 19:42:36 +0000
Message-ID: <40680.c389985739@nixpkgs.nixlore.dev>
In-Reply-To: <40680@nixpkgs.nixlore.dev>
References: <40680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40680#issuecomment-389985739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40680&attempt_id=19191f90-fd77-45b2-87d1-688817754639)

Attempted: perlPackages.AppSt

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/djqpvclcj643fp11mk7ya1dwx62nfpfk-perl-App-St-1.1.4/lib  /nix/store/djqpvclcj643fp11mk7ya1dwx62nfpfk-perl-App-St-1.1.4/bin
patching script interpreter paths in /nix/store/djqpvclcj643fp11mk7ya1dwx62nfpfk-perl-App-St-1.1.4
checking for references to /build in /nix/store/djqpvclcj643fp11mk7ya1dwx62nfpfk-perl-App-St-1.1.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/06s45xzxidwv7cshczfkiq09xj9m99qi-perl-App-St-1.1.4-devdoc
gzipping man pages under /nix/store/06s45xzxidwv7cshczfkiq09xj9m99qi-perl-App-St-1.1.4-devdoc/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/06s45xzxidwv7cshczfkiq09xj9m99qi-perl-App-St-1.1.4-devdoc
checking for references to /build in /nix/store/06s45xzxidwv7cshczfkiq09xj9m99qi-perl-App-St-1.1.4-devdoc...
/nix/store/djqpvclcj643fp11mk7ya1dwx62nfpfk-perl-App-St-1.1.4
```
