From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Wed, 26 Aug 2020 17:31:39 +0000
Message-ID: <79370.c681020643@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-681020643
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC device-tree parameters are a feature of the raspberry pi bootloader, and don't work with the standard device-tree toolchain (including `dtc`). I usually just copy the source for the overlay and manually insert the parameter.

I'd quite like to have this in for 20.09, is that looking likely?
