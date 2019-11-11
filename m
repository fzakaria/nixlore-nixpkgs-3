From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Mon, 11 Nov 2019 09:39:34 +0000
Message-ID: <73158.c552366746@nixpkgs.nixlore.dev>
In-Reply-To: <73158@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#issuecomment-552366746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the common. Just consider them as if they were two separate packages. Then, in `python-packages.nix` you import and call them.
