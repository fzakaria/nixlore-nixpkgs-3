From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: Fallback to mktemp -d for temporary QT root.
Date: Sun, 10 Sep 2017 07:41:10 +0000
Message-ID: <28237.c328325681@nixpkgs.nixlore.dev>
In-Reply-To: <28237@nixpkgs.nixlore.dev>
References: <28237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28237#issuecomment-328325681
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I added some sort of exit hook, it works locally
