From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Fri, 24 Jan 2025 07:35:55 +0000
Message-ID: <32279.c2611846183@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-2611846183
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to add `bcachefs` to base profile (so installation ISOs will have it) and currently I'm using the workaround mentioned in this thread: https://github.com/NixOS/nixpkgs/pull/361461/files#diff-9eec9a1adb24b18ba738a71a0fe7b4116783b8c7df90268a4a1d1abc281a05d7R54

I'd like to get some comments if that workaround is appropriate to be included officially.
