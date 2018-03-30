From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove Java 7 and Java 9, bootstrap JDK 10 via JDK 10
Date: Fri, 30 Mar 2018 16:44:33 +0000
Message-ID: <38097.c377566834@nixpkgs.nixlore.dev>
In-Reply-To: <38097@nixpkgs.nixlore.dev>
References: <38097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38097#issuecomment-377566834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38097&attempt_id=65cc6af3-ad11-456c-8997-b6d7c898f6c4)

Attempted: openjdk8

Partial log (click to expand)
```
these paths will be fetched (56.31 MiB download, 168.63 MiB unpacked):
  /nix/store/p417q2rl7dfpjc98rbn1r8hlg30b18hi-zulu1.8.0_121-8.20.0.5
  /nix/store/qv1jbhrfj7wi614kgwbh4aw39xinyjii-hook
copying path '/nix/store/qv1jbhrfj7wi614kgwbh4aw39xinyjii-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/p417q2rl7dfpjc98rbn1r8hlg30b18hi-zulu1.8.0_121-8.20.0.5' from 'https://cache.nixos.org'...
/nix/store/p417q2rl7dfpjc98rbn1r8hlg30b18hi-zulu1.8.0_121-8.20.0.5
```
