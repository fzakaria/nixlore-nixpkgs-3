From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set RTC to local
Date: Sat, 22 Sep 2018 14:08:42 +0000
Message-ID: <47165.c423746700@nixpkgs.nixlore.dev>
In-Reply-To: <47165@nixpkgs.nixlore.dev>
References: <47165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47165#issuecomment-423746700
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd put `time.hardwareClockInLocalTime = true;` into your `configuration.nix`.
