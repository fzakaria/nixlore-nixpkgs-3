From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Fri, 22 May 2020 21:26:16 +0000
Message-ID: <80005.c632914661@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#issuecomment-632914661
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem this PR aims to fix (#79954) seems to have been a result of mixing 19.03 and unstable, as discussed in #84043. However, the problem has gone away with 20.03, and probably never was a direct result of using `v4l`.
