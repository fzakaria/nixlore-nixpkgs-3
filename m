From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 83: python-2.7.17: 2 advisories
Date: Fri, 08 May 2020 23:15:44 +0000
Message-ID: <79729.c626059014@nixpkgs.nixlore.dev>
In-Reply-To: <79729@nixpkgs.nixlore.dev>
References: <79729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79729#issuecomment-626059014
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvd.nist.gov/vuln/detail/CVE-2019-9674 does not apply to python2, see https://bugs.python.org/issue36462
for https://nvd.nist.gov/vuln/detail/CVE-2020-8492 unstable is at 2.7.18 which is unaffected, 19.09 is EOL but 20.03 seems to miss the fix.

Patch is here: https://github.com/python/cpython/pull/18284/files
