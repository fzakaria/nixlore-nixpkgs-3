From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.3.0 -> 3.3.1
Date: Tue, 21 Nov 2017 18:55:09 +0000
Message-ID: <30946.c346125587@nixpkgs.nixlore.dev>
In-Reply-To: <30946@nixpkgs.nixlore.dev>
References: <30946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30946#issuecomment-346125587
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh if we set `-DBUILD_PROTOBUF=OFF` and `-DPROTOBUF_UPDATE_FILES=ON` then `pythonPackages.opencv3` fails to build with the error mentioned by @orivej above. That error seems to be a bug in opencv.
