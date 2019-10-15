From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: samba-4.10.8: 3 advisories
Date: Tue, 15 Oct 2019 12:27:22 +0000
Message-ID: <70126.c542186399@nixpkgs.nixlore.dev>
In-Reply-To: <70126@nixpkgs.nixlore.dev>
References: <70126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70126#issuecomment-542186399
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this one is a false positive. One of the CVEs is addressed by b5b92e015ca4c13d008c435b3739a55a3ab66176 and the rest does not seem to apply.

CVE-2018-1050: 4.10 not affected
CVE-2018-1057: 4.10 not affected
CVE-2019-10197: https://www.samba.org/samba/history/samba-4.10.8.html
