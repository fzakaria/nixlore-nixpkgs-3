From: "lebel" <lebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-udev-rules: use proper path for udev/rules.d
Date: Wed, 15 Nov 2017 16:51:05 +0000
Message-ID: <31705.c344655216@nixpkgs.nixlore.dev>
In-Reply-To: <31705@nixpkgs.nixlore.dev>
References: <31705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31705#issuecomment-344655216
X-GitHub-Login: lebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see **/etc/udev/rules.d/51-android.rules** on my machine and adb doesn't work without root, that's my point.  Maybe it is something I forgot to do in configuration.nix.
