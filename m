From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed link to the installation instructions
Date: Thu, 27 Feb 2014 13:59:25 +0000
Message-ID: <1841.c36243770@nixpkgs.nixlore.dev>
In-Reply-To: <1841@nixpkgs.nixlore.dev>
References: <1841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1841#issuecomment-36243770
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, I have added a static identifier to that chapter and adapted the link. I also tested it locally using `nix-build -A config.system.build.manual.manual` and it worked.
