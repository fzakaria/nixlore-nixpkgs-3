From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Tue, 26 Mar 2019 13:41:42 +0000
Message-ID: <47764.c476641912@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-476641912
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I fixed the issue left when renaming the attributes.
I tested adding more than one layout and it works as expected.
I also added options to install all possible xkb components (compat, geometry, ...) but I haven't tested it properly. I doesn't break the existing functionality, though.
