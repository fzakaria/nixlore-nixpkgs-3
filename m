From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Fri, 15 May 2020 08:18:46 +0000
Message-ID: <87865.c629100351@nixpkgs.nixlore.dev>
In-Reply-To: <87865@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865#issuecomment-629100351
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically avoid having multiple versions, especially in `python-packages.nix`. If the stable one is broken already, maybe remove it?
