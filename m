From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: init at git-2016-05-18
Date: Tue, 05 Apr 2016 21:06:13 +0000
Message-ID: <14479.c205984530@nixpkgs.nixlore.dev>
In-Reply-To: <14479@nixpkgs.nixlore.dev>
References: <14479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14479#issuecomment-205984530
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like `pkgs.linuxPackages_4_1.bcc`. Now if you change the variable `linux` to `kernel` in your expression (same way in e.g `pkgs/os-specific/linux/cryptodev/default.nix`) it should automatically compile against the matching kernel version/headers.
