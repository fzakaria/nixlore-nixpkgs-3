From: "tindzk" <tindzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Mon, 12 Dec 2016 13:55:14 +0000
Message-ID: <20794.c266436411@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-266436411
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp From my understanding, PatchELF was applied to the `.so` file and replaced it by a shell script. This seems to be the issue we are encountering: https://github.com/NixOS/patchelf/issues/108
