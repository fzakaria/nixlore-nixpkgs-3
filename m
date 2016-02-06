From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: populate bin output
Date: Sat, 06 Feb 2016 15:09:02 +0000
Message-ID: <12845.c180785661@nixpkgs.nixlore.dev>
In-Reply-To: <12845@nixpkgs.nixlore.dev>
References: <12845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12845#issuecomment-180785661
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated changing the `--with-drivers-path` configure option, but unfortunately that doesn't just set the installation path, it also changes the default runtime search path.
