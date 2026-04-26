From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sun, 26 Apr 2026 17:20:24 +0000
Message-ID: <513364.c4322574866@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#issuecomment-4322574866
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260426172024.GwXbyUtti-m9gXQOFuIpWGeS0_lq1CRgTivbrxRJu3Q@z>

Discovered further issues with the module:

> linux-rt has been removed due to lack of maintenance

Hmmh. Removed from the module. It is not strictly necessary, but obviously useful. If https://github.com/NixOS/nixpkgs/pull/471091 lands some time, we could add an override of the kernel packages again.
