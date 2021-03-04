From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll build can't find jekyll-gist
Date: Thu, 04 Mar 2021 14:46:33 +0000
Message-ID: <22238.c790670110@nixpkgs.nixlore.dev>
In-Reply-To: <22238@nixpkgs.nixlore.dev>
References: <22238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22238#issuecomment-790670110
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should probably install `jekyll.override { withOptionalDependencies = true; }` instead - jekyll-gist appears to be part of that.
