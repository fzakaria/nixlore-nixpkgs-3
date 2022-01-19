From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Wed, 19 Jan 2022 22:07:22 +0000
Message-ID: <15516.c1016916872@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-1016916872
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cizra yep, eventually found the relevant modules on a different question about Ubuntu, thanks for the heads-up though.

I still think there should be config options for these module sets (`boot.lvm.enableCache` maybe?) -- after all, isn't it part of the point of NixOS?
