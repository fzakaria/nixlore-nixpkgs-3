From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Slic3r: 1.2.7 -> 1.2.9
Date: Thu, 22 Oct 2015 18:32:58 +0000
Message-ID: <10533.c150315554@nixpkgs.nixlore.dev>
In-Reply-To: <10533@nixpkgs.nixlore.dev>
References: <10533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10533#issuecomment-150315554
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Thanks for the info. perl-Encode-Locale was a runtime dependency, so I wasn't sure whether other packages were affected. However, 1.05 was already in master, so no need for my change. I tried `nox-review wip`, but that gave unrelated errors (related to me having `jdk = oracle-jdk` as default). I'll try to fix those in a different PR. Travis thinks things are fine now.
