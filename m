From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove linux-chromiumos-3.14.nix
Date: Sun, 23 Apr 2017 13:04:12 +0000
Message-ID: <25145.c296441940@nixpkgs.nixlore.dev>
In-Reply-To: <25145@nixpkgs.nixlore.dev>
References: <25145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25145#issuecomment-296441940
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not maintained by kernel.org anymore. However, if you'd alternatively prefer to switch the .nix here to a more recent commit from the chromeos people, and then make sure to track their git repo carefully, that'd be a satisfactory solution to me. But IMHO it's easier and probably better to just get rid of ancient kernels.
