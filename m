From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add support for libssh and speex
Date: Wed, 05 Sep 2018 14:44:25 +0000
Message-ID: <46078.c418757567@nixpkgs.nixlore.dev>
In-Reply-To: <46078@nixpkgs.nixlore.dev>
References: <46078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46078#issuecomment-418757567
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin error is a 504 (Gateway Timeout) accessing the cache, looks unrelated:
```
unable to download 'https://cache.nixos.org/nar/0qcjkw8n1ll86mp785gmkbq2l93z1vy3749mgv2bzcb9a3rcz7rk.nar.xz': HTTP error 504 (curl error: No error)
```
