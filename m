From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Iosevka: build from source, custom font sets
Date: Sun, 26 Nov 2017 23:34:24 +0000
Message-ID: <31835.c347048242@nixpkgs.nixlore.dev>
In-Reply-To: <31835@nixpkgs.nixlore.dev>
References: <31835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31835#issuecomment-347048242
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this makes Iosevka unavaible on aarch64 Linux and Darwin because now it depends on otfcc which only supports x86/64 Linux.
