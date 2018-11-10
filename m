From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-opencv: fix build and #47595
Date: Sat, 10 Nov 2018 20:05:46 +0000
Message-ID: <50192.c437617156@nixpkgs.nixlore.dev>
In-Reply-To: <50192@nixpkgs.nixlore.dev>
References: <50192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50192#issuecomment-437617156
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that, but the repository for haskell-opencv contains two packages at the same time and the [patch](https://github.com/LumiGuide/haskell-opencv/commit/cd613e200aa20887ded83256cf67d6903c207a60.patch) assumes subdirectories `opencv` and `opencv-extra` which are uploaded separately to hackage and are therefore (I assume) not contained in the source of opencv for nixpkgs.
