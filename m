From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add armv7a-linux system
Date: Fri, 07 Dec 2018 14:35:23 +0000
Message-ID: <51628.c445250954@nixpkgs.nixlore.dev>
In-Reply-To: <51628@nixpkgs.nixlore.dev>
References: <51628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51628#issuecomment-445250954
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ARMv7-A is the "Application" (profile?) of the ARM architecture, which I presume is what armv7a refers to. ARM also has big-endian and little-endian variations, so I presume the armv7l stands for little-endian. Both of these should be correct, although if something is looking for one where only the other exists that will be problematic.
