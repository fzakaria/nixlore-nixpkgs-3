From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.dolphin: add missing dependencies to fix build
Date: Sat, 01 Dec 2018 16:17:08 +0000
Message-ID: <51301.c443437444@nixpkgs.nixlore.dev>
In-Reply-To: <51301@nixpkgs.nixlore.dev>
References: <51301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51301#issuecomment-443437444
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be disabled on Darwin and ARM platforms because it can't build.
