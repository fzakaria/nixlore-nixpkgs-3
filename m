From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita 4.2.2 fails to build
Date: Fri, 26 Jul 2019 17:22:41 +0000
Message-ID: <65420.c515534174@nixpkgs.nixlore.dev>
In-Reply-To: <65420@nixpkgs.nixlore.dev>
References: <65420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65420#issuecomment-515534174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openjpeg_1 tests fail since dcea5637d847d640e0f2fae8839ebe8f97456527
Krita seems to build fine with openjpeg_2 now, the explicit use of openjpeg_1 was added back in 2016.
