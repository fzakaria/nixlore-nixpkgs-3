From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config interacts badly with swapDevices.*.randomEncryption.enable=true
Date: Sat, 08 Aug 2020 01:33:47 +0000
Message-ID: <86353.c670804530@nixpkgs.nixlore.dev>
In-Reply-To: <86353@nixpkgs.nixlore.dev>
References: <86353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86353#issuecomment-670804530
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This took less effort than i expected. I'm working on it here https://github.com/buckley310/nixpkgs/tree/swap-tracking
Still need to test it some more...

i think the reason filesystems go in the hardware config is so that its technically possible to have everything except the hardware config shared across multiple machines, but I'm not totally sure. I don't use it that way.
