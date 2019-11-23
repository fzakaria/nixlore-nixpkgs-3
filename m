From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tightvnc: add patches for CVE-2019-8287, CVE-2019-15678, CVE-2019-15679 & CVE-2019-15680
Date: Sat, 23 Nov 2019 17:56:44 +0000
Message-ID: <73970.c557819200@nixpkgs.nixlore.dev>
In-Reply-To: <73970@nixpkgs.nixlore.dev>
References: <73970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73970#issuecomment-557819200
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no upstream. TightVNC 1.x is essentially abandoned, 2.x is proprietary. See https://www.openwall.com/lists/oss-security/2018/12/10/5 for more on their attitude. I had to track down & port these patches myself, which is why even debian don't have this fixed yet (I've sent them a link to this PR though).
