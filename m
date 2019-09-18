From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Wed, 18 Sep 2019 22:26:53 +0000
Message-ID: <68952.c532890784@nixpkgs.nixlore.dev>
In-Reply-To: <68952@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#issuecomment-532890784
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marius851000  I never tried xcom in wine. (only native openxcom, but it a bit different thing)..

If you have vulkan capable video (and dx12 capable game) you welcomed to add vk3d support as well (but vk3d.nix should go into wine's subdir, because it meaningless outside wine) -- I can't do it myself, because I haven't vk capable video to test. (or if you willing to test -- I can do it myself)
