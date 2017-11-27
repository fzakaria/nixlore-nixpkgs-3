From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: Fix for CVE-2017-16943 RCE vuln
Date: Mon, 27 Nov 2017 09:35:51 +0000
Message-ID: <32101.c347126934@nixpkgs.nixlore.dev>
In-Reply-To: <32101@nixpkgs.nixlore.dev>
References: <32101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32101#issuecomment-347126934
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use fetchpatch on https://git.exim.org/exim.git/patch/4e6ae6235c68de243b1c2419027472d7659aa2b4 instead of commiting directly.
