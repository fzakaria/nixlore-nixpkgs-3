From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 16:18:00 +0000
Message-ID: <2020.c38704530@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38704530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72: I don't understand what you mean:
- Almost all packages with GUI depend (transitively) on freetype. AFAIK Hydra only distributes transitively closed sets, so it would mean we would distribute practically no binaries.
- How would this allow to get people a patent-free setup? I don't think there is need to only distribute patent-free binaries. The patented stuff can get downloaded only if one triggers it with an explicit switch.
