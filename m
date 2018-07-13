From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.2 -> 0.2.0
Date: Fri, 13 Jul 2018 07:16:05 +0000
Message-ID: <43386.c404747873@nixpkgs.nixlore.dev>
In-Reply-To: <43386@nixpkgs.nixlore.dev>
References: <43386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43386#issuecomment-404747873
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to fix the aarch64-build, but I do not know what causes this problems. The error log hints to SDL2, where this define seems to be missing on the aarch64-branch.

Furthermore, I am not sure if this games even runs on other platforms than x86_64, which is btw the only target on the [official website](https://openrct2.org/downloads/master/latest).
