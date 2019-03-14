From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberation_ttf: 2.00.4 -> 2.00.5
Date: Thu, 14 Mar 2019 08:06:13 +0000
Message-ID: <57604.c472744384@nixpkgs.nixlore.dev>
In-Reply-To: <57604@nixpkgs.nixlore.dev>
References: <57604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57604#issuecomment-472744384
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a source build is a generally preferred situation; committing to reproducibility via `outputHash` is a relatively bold move, although of course if reproducibility can be ensured it is nice.

But I don't keep up with making Fontforge output reproducible.
