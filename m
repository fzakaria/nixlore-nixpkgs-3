From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.8.1
Date: Sat, 30 Nov 2019 15:13:38 +0000
Message-ID: <60826.c559980837@nixpkgs.nixlore.dev>
In-Reply-To: <60826@nixpkgs.nixlore.dev>
References: <60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-559980837
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone add the security label to this PR?

https://nvd.nist.gov/vuln/detail/CVE-2019-9232
https://nvd.nist.gov/vuln/detail/CVE-2019-9325
https://nvd.nist.gov/vuln/detail/CVE-2019-9433
https://nvd.nist.gov/vuln/detail/CVE-2019-9371

Though the last of them actually seems to be more of a `libwebm` issue.

Would probably be best to bump this to 1.8.1 too.
