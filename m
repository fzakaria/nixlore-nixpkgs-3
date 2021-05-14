From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Fri, 14 May 2021 00:33:42 +0000
Message-ID: <74736.c840916310@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-840916310
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT (Aug 2021)**: `linuxPackages_5_13` and `linuxPackages_5_12` gave me this same error, still on `linuxPackages_5_10`


Thanks, can confirm `linuxPackages_5_10` works. `linuxPackages_5_4` has an unrelated bug with my configuration under `21.05` so I'm glad there's a working kernel for me!
