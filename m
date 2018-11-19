From: "bts" <bts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: add 0.20
Date: Mon, 19 Nov 2018 14:54:13 +0000
Message-ID: <50642.c439919615@nixpkgs.nixlore.dev>
In-Reply-To: <50642@nixpkgs.nixlore.dev>
References: <50642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50642#issuecomment-439919615
X-GitHub-Login: bts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-shell -p nox --run "nox-review wip"` but this didn't appear to rebuild all packages that use `isl`?

```
==> We're in a git repo, trying to fetch it                                                                                                                                                                                                                                                                          
Building in /run/user/1001/nox-review-8zisflqa: isl_0_17 isl                                                                                                                                                                                                                                                         
Invoking nix-build -A isl_0_17 -A isl /home/bts/code/nixpkgs                                                                                                                                                                                                                                                         
these paths will be fetched (0.64 MiB download, 2.37 MiB unpacked):                                                                                                                                                                                                                                                  
  /nix/store/wkn7b37wwr1ggjmaq0f8jng69vy9j812-isl-0.17.1                                                                                                                                                                                                                                                             
copying path '/nix/store/wkn7b37wwr1ggjmaq0f8jng69vy9j812-isl-0.17.1' from 'https://cache.nixos.org'...                                                                                                                                                                                                              
/nix/store/wkn7b37wwr1ggjmaq0f8jng69vy9j812-isl-0.17.1                                                                                                                                                                                                                                                               
/nix/store/8pr2m3kvzh5a6zh4nd12ydnlyw6bkrhv-isl-0.20                                                                                                                                                                                                                                                                 
Result in /run/user/1001/nox-review-8zisflqa                                                                                                                                                                                                                                                                         
total 0                                                                                                                                                                                                                                                                                                              
lrwxrwxrwx 1 bts users 54 Nov 19 09:51 result -> /nix/store/wkn7b37wwr1ggjmaq0f8jng69vy9j812-isl-0.17.1                                                                                                                                                                                                              
lrwxrwxrwx 1 bts users 52 Nov 19 09:51 result-2 -> /nix/store/8pr2m3kvzh5a6zh4nd12ydnlyw6bkrhv-isl-0.20
```
