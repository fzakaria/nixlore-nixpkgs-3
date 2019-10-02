From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: kconfig-5.54.0: 1 advisory
Date: Wed, 02 Oct 2019 10:02:32 +0000
Message-ID: <70102.c537425263@nixpkgs.nixlore.dev>
In-Reply-To: <70102@nixpkgs.nixlore.dev>
References: <70102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70102#issuecomment-537425263
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel @nyanloutre do you happen to know if we still have KDE 4.x deps somewhere in NixOS (all the way to 19.03)? If so we'll also need to backport https://cgit.kde.org/kdelibs.git/patch/?id=2c3762feddf7e66cf6b64d9058f625a715694a00 into kdelibs.
