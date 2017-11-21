From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: deny networkmanager from managing the ve-* and vb-* NICs
Date: Tue, 21 Nov 2017 13:12:40 +0000
Message-ID: <31888.c346022388@nixpkgs.nixlore.dev>
In-Reply-To: <31888@nixpkgs.nixlore.dev>
References: <31888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31888#issuecomment-346022388
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed a change to handle this via udev rules.

When this gets merged I will also cherry-pick this bugfix on `release-17.09`.
