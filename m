From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 14.0.0 -> 15.2.0, python3Packages.janome: init at 0.5.2
Date: Fri, 25 Dec 2026 17:13:08 +0000
Message-ID: <600440.c8071989963@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440#issuecomment-8071989963
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure caused by #591501, fixed by disabling the metadata check (since `tauon`/`tauonmb` are much more the package name than `tauon-music-box` is).
