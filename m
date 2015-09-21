From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox: enable libsndfile, amr-nb, amr-wb
Date: Mon, 21 Sep 2015 10:11:26 +0000
Message-ID: <9824.c141932331@nixpkgs.nixlore.dev>
In-Reply-To: <9824@nixpkgs.nixlore.dev>
References: <9824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9824#issuecomment-141932331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, our license filter triggers on any dependencies, not just explicitly specified packages, so there seems no need to propagate such choice. But as you write, some packages are doing that, so I'm not certain and it's not important for me in any case.
