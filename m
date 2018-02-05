From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 4.15 breakage tracking
Date: Mon, 05 Feb 2018 20:22:41 +0000
Message-ID: <34459.c363209665@nixpkgs.nixlore.dev>
In-Reply-To: <34459@nixpkgs.nixlore.dev>
References: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459#issuecomment-363209665
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, good to know thank you! Is that why zfsUnstable works?

Presumably, yes. The fixes are already in master, and a few people have mentioned cherry-picking them on the last release as well, but I see no reason to take the risk when I can stay on 4.14 until the official release.
