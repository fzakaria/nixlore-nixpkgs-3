From: "shibumi" <shibumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Sun, 20 Oct 2019 14:35:14 +0000
Message-ID: <70352.c544258053@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-544258053
X-GitHub-Login: shibumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I can confirm. You don't need smartcard features or even a gpg-agent for the gpg support in systemd. The only purpose of this gpg keyring for systemd is too verifying gpg signed tarballs and raw gpt images. This should happen without user interaction so no smartcard support needed.
