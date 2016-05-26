From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Thu, 26 May 2016 21:35:01 +0000
Message-ID: <15686.c222001712@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-222001712
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point...I updated the title to reflect that it's actually SSH that is the problem. Nice find on the old patch. So essentially, the openssh derivation would need some darwin-specific changes?
