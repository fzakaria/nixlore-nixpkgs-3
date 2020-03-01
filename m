From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Sun, 01 Mar 2020 07:45:43 +0000
Message-ID: <81365.c593067193@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593067193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if `networking.enableIPv6 = true` (and it is by default), you have no guarantee that IPv6 actually works. For mobile devices that can even change dynamically, and it's my perception that people especially want to encrypt DNS on connections like in a coffee shop, hotel, ... and those in my experience tend not to have IPv6.
