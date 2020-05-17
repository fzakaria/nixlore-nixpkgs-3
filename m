From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Sun, 17 May 2020 20:33:13 +0000
Message-ID: <88032.c629856589@nixpkgs.nixlore.dev>
In-Reply-To: <88032@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#issuecomment-629856589
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran all the `nixosTests.networking.scripted` tests, they still succeed.

@goertzenator can you give this a try? Maybe we could also add setting a custom mac address on a bridge, if that's what your setup looks like (https://github.com/NixOS/nixpkgs/pull/87116#issuecomment-629229535).
