From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: 1.0.1 -> 1.1.0
Date: Wed, 18 Mar 2020 06:56:03 +0000
Message-ID: <82241.c600455591@nixpkgs.nixlore.dev>
In-Reply-To: <82241@nixpkgs.nixlore.dev>
References: <82241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82241#issuecomment-600455591
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam This was unfortunate. I didn't leave a comment stating that this needs further testing and attention, so you merged it of course.

However, during changes from `tpm2-pkcs11 v1.0.1` to `v1.1.0` significant database changes happened, with users strictly advised to make backups of their database beforehand. Do you know how that should be handled in future releases? I guess we don't need to revert _this_, as the `tpm2-module` just landed in unstable and this software likely isn't used widely.
