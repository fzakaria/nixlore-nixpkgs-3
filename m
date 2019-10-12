From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: curl-7.64.0: 2 advisories
Date: Sat, 12 Oct 2019 13:15:38 +0000
Message-ID: <70084.c541324092@nixpkgs.nixlore.dev>
In-Reply-To: <70084@nixpkgs.nixlore.dev>
References: <70084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70084#issuecomment-541324092
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaving the TFTP vulnerabilities open &ndash; there's also https://curl.haxx.se/docs/CVE-2019-5436.html  The patches don't just apply, TFTP shouldn't be used at all by anyone minding security, and 19.03 EOL isn't too far off.

Of course, feel free to fix those yourself (anyone).
