From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sun, 17 May 2020 05:34:19 +0000
Message-ID: <77714.c629746199@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-629746199
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I also added JPEG2K and imagequant support, as it seemed like fairly low-hanging fruit 🤷‍♂️ 

This is based on the assumption that it was not building with such features enabled already, which the logs seemed to indicate. 

Anyway, these can be “optionalized” later if needed.
