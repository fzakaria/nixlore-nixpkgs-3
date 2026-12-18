From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] mobile-broadband-provider-info: 20240407 -> 20261111
Date: Fri, 18 Dec 2026 21:48:56 +0000
Message-ID: <604394.r6418595029@nixpkgs.nixlore.dev>
In-Reply-To: <604394@nixpkgs.nixlore.dev>
References: <604394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604394#pullrequestreview-6418595029
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release as per upstream's `README.md`
- Verified that `mobile-broadband-provider-info` builds on all 3 major platforms
- Verified that `networkmanager` (revdep) builds on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
