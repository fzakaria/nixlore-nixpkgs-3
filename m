From: "Vaisakhkm2625" <Vaisakhkm2625@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Sun, 10 Mar 2024 17:20:16 +0000
Message-ID: <23926.c1987300455@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-1987300455
X-GitHub-Login: Vaisakhkm2625
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
 sudo nix-collect-garbage --delete-older-than 15d
```
 fixed this for me... *don't forget sudo*
