From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wifi: Include CRDA regulatory database
Date: Wed, 24 Jul 2019 21:53:09 +0000
Message-ID: <65335.c514813983@nixpkgs.nixlore.dev>
In-Reply-To: <65335@nixpkgs.nixlore.dev>
References: <65335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65335#issuecomment-514813983
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you split these commits like?
```
nixos/networkmanager: Include CRDA regulartory database
nixos/wpa_supplicant: ...

...other modules touched
```
