From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel privilege escalation CVE-2014-9322
Date: Thu, 18 Dec 2014 13:06:17 +0000
Message-ID: <5386.c67483022@nixpkgs.nixlore.dev>
In-Reply-To: <5386@nixpkgs.nixlore.dev>
References: <5386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5386#issuecomment-67483022
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2014-9322 claims that 3.17.5 is not vulnerable, and we have 3.17.7 already (.6 on 14.12). The default kernel is 3.14.27, which was released two days ago, so it's likely patched as well (I'll pick that bump to releases).
