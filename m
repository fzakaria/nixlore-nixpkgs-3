From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nssModules: include correct systemd output
Date: Thu, 15 Dec 2016 16:53:43 +0000
Message-ID: <21175.c267379758@nixpkgs.nixlore.dev>
In-Reply-To: <21175@nixpkgs.nixlore.dev>
References: <21175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21175#issuecomment-267379758
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, it uses `makeLibraryPath`, which prefers `.lib` to `.out`, of course.
