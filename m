From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Mon, 19 Sep 2016 15:58:31 +0000
Message-ID: <18755.c248035067@nixpkgs.nixlore.dev>
In-Reply-To: <18755@nixpkgs.nixlore.dev>
References: <18755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755#issuecomment-248035067
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought the lesson learned from NixOS was that shebangs were somewhat evil and `/usr/bin/env` was just a least-painful compromise. No problem adding it if you like, though.

Well, between no shebang and `/usr/bin/env` shebang I would advise for
the latter — I agree that the buildscript shouldn't rely on that, but 
running the script manually becomes easier.
