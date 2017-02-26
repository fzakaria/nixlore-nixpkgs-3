From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-sensor-proxy: init at 2.2 and nixos module
Date: Sun, 26 Feb 2017 12:46:57 +0000
Message-ID: <17303.c282553468@nixpkgs.nixlore.dev>
In-Reply-To: <17303@nixpkgs.nixlore.dev>
References: <17303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17303#issuecomment-282553468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg you can add an assertion to exclude v4.9 (check if ` versionAtLeast kernel.version incompatibleKernelVersion`). We have also v4.10 in nixpkgs.
