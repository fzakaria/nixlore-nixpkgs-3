From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: py: Could not find a version that satisfies the requirement pluggy
Date: Thu, 02 May 2019 03:04:17 +0000
Message-ID: <60684.c488539817@nixpkgs.nixlore.dev>
In-Reply-To: <60684@nixpkgs.nixlore.dev>
References: <60684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60684#issuecomment-488539817
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simpson on IRC suggested using `sed -i "s/odfpy>=0.9, <0.10/odfpy/" setup.py` in postPatch to fix this type of problem
