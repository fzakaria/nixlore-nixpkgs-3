From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD: memtest is missing in UEFI mode
Date: Sun, 25 Jun 2017 06:36:16 +0000
Message-ID: <26815.c310885703@nixpkgs.nixlore.dev>
In-Reply-To: <26815@nixpkgs.nixlore.dev>
References: <26815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26815#issuecomment-310885703
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`memtest86+` is not compatible with UEFI mode, I suppose. The proprietary `memtest86` does, but is marked as broken at the moment.
