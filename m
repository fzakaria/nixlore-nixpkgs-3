From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Wed, 20 Dec 2017 16:47:17 +0000
Message-ID: <23432.c353117098@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#issuecomment-353117098
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really test this right now, but have no fundamental objections if it doesn't break 64-bit stuff.

Main question: can the 32-bit symbols be expressed as a diff from the 64-bit ones, so it's clearer how they differ? Or will the diff be the same size as the full list?
