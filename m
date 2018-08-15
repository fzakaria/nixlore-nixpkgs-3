From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twemoji-color-font: 1.3 -> 1.4
Date: Wed, 15 Aug 2018 13:21:43 +0000
Message-ID: <45065.c413195407@nixpkgs.nixlore.dev>
In-Reply-To: <45065@nixpkgs.nixlore.dev>
References: <45065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45065#issuecomment-413195407
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build fails, but apparently that is [not new](https://nix-cache.s3.amazonaws.com/log/hgi21ki7vk3alnfskbadz6qjk7pki8xk-twemoji-color-font-1.3.drv) (although the failure is a bit different). Please restrict the `meta.platforms` attribute to linux.
