From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde5.spectacle: use postInstall instead of postFixup
Date: Sun, 17 Jul 2016 09:16:21 +0000
Message-ID: <17031.c233172854@nixpkgs.nixlore.dev>
In-Reply-To: <17031@nixpkgs.nixlore.dev>
References: <17031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17031#issuecomment-233172854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, many KDE applications use `postInstall` and in general wrapping is typically done in the `installPhase`.
