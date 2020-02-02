From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add patches for CVE-2020-7039 and CVE-2020-7211
Date: Sun, 02 Feb 2020 00:38:12 +0000
Message-ID: <79050.c581084673@nixpkgs.nixlore.dev>
In-Reply-To: <79050@nixpkgs.nixlore.dev>
References: <79050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79050#issuecomment-581084673
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle - TIL about the `excludes` option; thanks! That seems to have worked, so I switched to that.

@GrahamcOfBorg build qemu
