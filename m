From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: Fix output directories by not setting DESTDIR. Fixes #32150
Date: Mon, 04 Dec 2017 17:50:27 +0000
Message-ID: <32315.c349045037@nixpkgs.nixlore.dev>
In-Reply-To: <32315@nixpkgs.nixlore.dev>
References: <32315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32315#issuecomment-349045037
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this seems to cause a mass rebuild. Please review the full file for other modernizations.

Isn't e.g. `unpackCmd = "tar --lzip -xf";` obsolete?
Do the tests still fail on Darwin?
