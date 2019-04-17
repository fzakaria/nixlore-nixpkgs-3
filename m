From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS unstable fails to build with latest Kernel
Date: Wed, 17 Apr 2019 12:51:25 +0000
Message-ID: <59770.c484070582@nixpkgs.nixlore.dev>
In-Reply-To: <59770@nixpkgs.nixlore.dev>
References: <59770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59770#issuecomment-484070582
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are not always incompatible, just with this specific combination of versions. Modules usually don't depend too much on package versions, and the warning would probably be removed soon, possibly before that warning reaches the people who could benefit from it, so I'm not sure that'd be worth it.
