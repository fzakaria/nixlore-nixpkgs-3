From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.3.0 -> 3.3.1
Date: Sun, 05 Nov 2017 22:56:56 +0000
Message-ID: <30946.c342012988@nixpkgs.nixlore.dev>
In-Reply-To: <30946@nixpkgs.nixlore.dev>
References: <30946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30946#issuecomment-342012988
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed a change where I removed the `-DBUILD_PROTOBUF=OFF` and `-DPROTOBUF_UPDATE_FILES=ON` cmake flags which enables `pythonPackages.opencv3` to build.
