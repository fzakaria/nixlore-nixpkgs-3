From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: Fix for CVE-2017-16943 RCE vuln
Date: Mon, 27 Nov 2017 09:38:35 +0000
Message-ID: <32101.c347127625@nixpkgs.nixlore.dev>
In-Reply-To: <32101@nixpkgs.nixlore.dev>
References: <32101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32101#issuecomment-347127625
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch { stripLen = 1;` should fix that.
