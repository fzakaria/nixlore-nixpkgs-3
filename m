From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system wide pulseaudio: allow non-root access
Date: Thu, 30 Nov 2017 06:38:17 +0000
Message-ID: <32044.c348096338@nixpkgs.nixlore.dev>
In-Reply-To: <32044@nixpkgs.nixlore.dev>
References: <32044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32044#issuecomment-348096338
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a documentation deficiency: system wide pulseaudio already works for regular users in the `audio` group (since 66ee6e03e7963b0de6ae7e35eb334f6a2fd75944). Fixed in 905672f524e13b5b552b94ce1c2cafc51d4473c2.
