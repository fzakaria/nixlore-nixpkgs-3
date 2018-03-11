From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] merge master into staging
Date: Sun, 11 Mar 2018 07:55:30 +0000
Message-ID: <36756.c372096527@nixpkgs.nixlore.dev>
In-Reply-To: <36756@nixpkgs.nixlore.dev>
References: <36756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36756#issuecomment-372096527
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Paths with conflicts:
```
        both modified:   pkgs/development/libraries/epoxy/default.nix
        both modified:   pkgs/development/libraries/gtk+/3.x.nix
        both modified:   pkgs/development/python-modules/asgiref/default.nix
        both modified:   pkgs/development/python-modules/daphne/default.nix
        both modified:   pkgs/os-specific/linux/systemd/default.nix
```
The Python modules look fine. 

@shlevy @aszlig can you check the merge of systemd?
