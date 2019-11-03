From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix handling of lists in whitelistedLicenses and blacklistedLicenses
Date: Sun, 03 Nov 2019 17:09:47 +0000
Message-ID: <72070.c549158224@nixpkgs.nixlore.dev>
In-Reply-To: <72070@nixpkgs.nixlore.dev>
References: <72070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72070#issuecomment-549158224
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the multi license case is kind of awkward. I think it's better to handle it this way than to ignore it though. Luckily almost all multi-license cases I'm aware of are multiple free licenses. Combining free and unfree should be very rare.,
