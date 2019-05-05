From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 10:05:46 +0000
Message-ID: <56430.c489411212@nixpkgs.nixlore.dev>
In-Reply-To: <56430@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#issuecomment-489411212
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

Upgraded to 1.0.0, added some changes, rebased on `master` and force-pushed.

> In 1.0.0 I don't get the locale warning anymore. Can you confirm?

Negative. Still get the same error. However, I'm still on NixOS 18.09, maybe something changed in 19.03?

>  Also for me the INFOPATH is appended. Maybe you forgot to spawn a new shell?

Aha, yes! That seems to have been the issue. Added another commit (will squash before merge).
