From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Mon, 15 Aug 2022 11:48:51 +0000
Message-ID: <54707.c1214924854@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1214924854
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mount -o remount,size=8G /tmp` worked for me, but the size resets back to 2G after reboot. Is there a way to do this permanently?
