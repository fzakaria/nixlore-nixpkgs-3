From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enchant fails to find aspellWithDicts dictionaries
Date: Sat, 16 Sep 2017 14:20:31 +0000
Message-ID: <29429.c329971303@nixpkgs.nixlore.dev>
In-Reply-To: <29429@nixpkgs.nixlore.dev>
References: <29429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29429#issuecomment-329971303
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@01mf02 you can pass 
```
nixos-rebuild switch -I nixpkgs=https://github.com/FRidh/nixpkgs/archive/aspell.tar.gz)
```
 with your original config; no need to import.
