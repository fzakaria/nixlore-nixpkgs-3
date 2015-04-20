From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added hwinfo
Date: Mon, 20 Apr 2015 15:15:34 +0000
Message-ID: <7479.c94480849@nixpkgs.nixlore.dev>
In-Reply-To: <7479@nixpkgs.nixlore.dev>
References: <7479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7479#issuecomment-94480849
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately they do some magic with git to create a changelog and know the version, which fails when using .tar.gz. I've fixed the version issue, but not the changelog yet. I'll give this another look later tonight (probably use the git repo, instead of .tar.gz).
