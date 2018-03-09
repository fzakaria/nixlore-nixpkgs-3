From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: enable on darwin
Date: Fri, 09 Mar 2018 22:08:17 +0000
Message-ID: <36698.c371959157@nixpkgs.nixlore.dev>
In-Reply-To: <36698@nixpkgs.nixlore.dev>
References: <36698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36698#issuecomment-371959157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36698&attempt_id=425bb1cf-dcd3-4a46-92a3-4350fa668a24)

Partial log (click to expand)
```
these paths will be fetched (6.02 MiB download, 26.14 MiB unpacked):
  /nix/store/zaj4rmfk904rrmi38lbqwywd7iynb4cz-include-what-you-use-0.8
fetching path ‘/nix/store/zaj4rmfk904rrmi38lbqwywd7iynb4cz-include-what-you-use-0.8’...

*** Downloading ‘https://cache.nixos.org/nar/03n0z7b2m2n7mnkjb982dsxa4a7pwxb3hhsw3jsdlj4jbzb036b6.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/zaj4rmfk904rrmi38lbqwywd7iynb4cz-include-what-you-use-0.8’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 24 6166k   24 1521k    0     0  4146k      0  0:00:01 --:--:--  0:00:01 4146k
100 6166k  100 6166k    0     0  6443k      0 --:--:-- --:--:-- --:--:-- 6436k

/nix/store/zaj4rmfk904rrmi38lbqwywd7iynb4cz-include-what-you-use-0.8
```
