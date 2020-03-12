From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMinimal: don't include site-customise
Date: Thu, 12 Mar 2020 19:51:59 +0000
Message-ID: <82405.c598383439@nixpkgs.nixlore.dev>
In-Reply-To: <82405@nixpkgs.nixlore.dev>
References: <82405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82405#issuecomment-598383439
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I am looking into actually patching `site.py` instead of using `sitecustomize.py` because `sitecustomize.py` is loaded too late (https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-598296978).
