From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 13 Dec 2026 00:59:58 +0000
Message-ID: <594575.c7663252705@nixpkgs.nixlore.dev>
In-Reply-To: <594575@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#issuecomment-7663252705
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213005958.g9o4P8VwprlMUVJOEGeACUILqQ_vzWJHy9OkrhkN41Q@z>

Note: we need to add `systemd-timedated.socket` to `additionalUpstreamUnits`, otherwise `systemd-timedated.service` will fail to start.
