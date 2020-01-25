From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: add missing dependencies for teensy-loader
Date: Sat, 25 Jan 2020 06:26:01 +0000
Message-ID: <75560.c578381676@nixpkgs.nixlore.dev>
In-Reply-To: <75560@nixpkgs.nixlore.dev>
References: <75560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75560#issuecomment-578381676
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I ran into: Though most things work, the teensy restart program fails with `libudev.so.1: cannot open shared object file: No such file or directory`
