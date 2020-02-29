From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 29 Feb 2020 02:27:04 +0000
Message-ID: <80075.c592821122@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-592821122
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I build the derivation in a nix-shell works too:
```bash
 nix-shell -I nixpkgs=../nixpkgs/ -p hover
```
![image](https://user-images.githubusercontent.com/7820865/75599252-c627ce80-5a81-11ea-9023-96d0e2b008d0.png)
