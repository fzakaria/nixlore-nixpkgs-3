From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 8.1p1 -> 8.2p1
Date: Tue, 25 Feb 2020 11:22:58 +0000
Message-ID: <80196.c590819135@nixpkgs.nixlore.dev>
In-Reply-To: <80196@nixpkgs.nixlore.dev>
References: <80196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-590819135
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reintroduced the `withFIDO` option like suggested above by @artemist. However, there was no `stdenv.isUnix` attribute on my NixOS Linux system, so I used `stdenv.hostPlatform.isUnix` instead. Is that correct?
