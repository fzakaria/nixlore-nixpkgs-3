From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.base: 1.26.0 -> 1.27.0
Date: Sun, 19 Apr 2020 19:51:56 +0000
Message-ID: <85404.c616214864@nixpkgs.nixlore.dev>
In-Reply-To: <85404@nixpkgs.nixlore.dev>
References: <85404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85404#issuecomment-616214864
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which applications actually use this? I know SOGo (#79175 does), so we should test against that.

I would really prefer not having updates like this merged, if they break SOGo, especially if nothing else uses it. Same goes for #85400.
