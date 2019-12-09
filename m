From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: enable checkPhase on x86_64-linux
Date: Mon, 09 Dec 2019 15:17:20 +0000
Message-ID: <75317.c563286984@nixpkgs.nixlore.dev>
In-Reply-To: <75317@nixpkgs.nixlore.dev>
References: <75317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75317#issuecomment-563286984
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw build failures on Windows WSL in a Debian installation. I'll try to reproduce it. As the package isn't really useful on Windows this is not a huge issue though IMO. Also, the test failure didn't cause the derivation to fail, so it wouldn't impact users in anycase.
