From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change pmount download address and add platforms
Date: Tue, 24 Dec 2013 10:29:06 +0000
Message-ID: <1406.c31166712@nixpkgs.nixlore.dev>
In-Reply-To: <1406@nixpkgs.nixlore.dev>
References: <1406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1406#issuecomment-31166712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra old habits, thanks for the tip about udisks. Pmount seems to be used by pam_usb, so this commit may still be useful for someone.

pmount is also simpler…

After all, neither of two udisks services is on-by-default in NixOS.
